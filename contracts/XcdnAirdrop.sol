// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * Xcloudn (Xcdn) 空投发放合约
 *
 * 设计要点：
 * - 代币本身不改动，本合约只负责按要求把已经打进合约的 Xcdn 发给用户
 * - 首次领取随机 10 ~ 100 枚（含首尾）
 * - 邀请人额外获得 20 枚（被邀请人必须真实完成首次领取）
 * - 分享截图审核通过后，凭后端签名再领 50 枚，签名保证只有审核通过的人能领
 * - 总量硬上限 cap（本项目为 37,500,000 枚），发满即停
 * - 管理员只能：设置签名者、暂停、提取剩余代币；无法凭空发币、无法改变已领取记录
 */
interface IERC20 {
    function transfer(address to, uint256 amount) external returns (bool);
    function balanceOf(address account) external view returns (uint256);
}

contract XcdnAirdrop {
    // ============ 常量参数 ============
    uint256 public constant BASE_MIN = 10 * 1e18;      // 随机下限
    uint256 public constant BASE_MAX = 100 * 1e18;     // 随机上限
    uint256 public constant REFERRAL_BONUS = 20 * 1e18; // 邀请奖励
    uint256 public constant SHARE_BONUS = 50 * 1e18;    // 分享审核奖励

    // ============ 状态 ============
    IERC20 public immutable token;
    address public owner;
    address public signer;
    uint256 public immutable cap;
    bool public paused;

    uint256 public totalClaimed;
    uint256 public totalInvited;
    uint256 private nonce;

    mapping(address => bool) public hasClaimed;
    mapping(address => bool) public hasShareBonus;
    mapping(address => bool) public hasBeenInvited;

    // ============ 事件 ============
    event Claimed(address indexed user, uint256 amount, address indexed referrer);
    event ReferralPaid(address indexed referrer, address indexed invitee, uint256 amount);
    event ShareBonusPaid(address indexed user, uint256 amount);
    event SignerChanged(address indexed oldSigner, address indexed newSigner);
    event PausedSet(bool paused);
    event Withdrawn(address indexed to, uint256 amount);

    error NotOwner();
    error Paused();
    error AlreadyClaimed();
    error AlreadyPaid();
    error CapReached();
    error InsufficientBalance();
    error InvalidSignature();
    error ZeroAddress();
    error CannotInviteSelf();

    modifier onlyOwner() {
        if (msg.sender != owner) revert NotOwner();
        _;
    }

    constructor(address token_, address owner_, address signer_, uint256 cap_) {
        if (token_ == address(0) || owner_ == address(0) || signer_ == address(0)) revert ZeroAddress();
        token = IERC20(token_);
        owner = owner_;
        signer = signer_;
        cap = cap_;
    }

    // ============ 领取 ============
    /// @notice 首次领取，referrer 填已领取过的邀请人地址，没有则填 0
    function claim(address referrer) external returns (uint256 amount) {
        if (paused) revert Paused();
        if (hasClaimed[msg.sender]) revert AlreadyClaimed();
        if (referrer == msg.sender) revert CannotInviteSelf();

        amount = _randomAmount(msg.sender);
        if (totalClaimed + amount > cap) revert CapReached();
        if (token.balanceOf(address(this)) < amount) revert InsufficientBalance();

        hasClaimed[msg.sender] = true;
        totalClaimed += amount;
        if (!token.transfer(msg.sender, amount)) revert InsufficientBalance();
        emit Claimed(msg.sender, amount, referrer);

        // 邀请奖励：仅当 invitee 是首次被该 referrer 记录，且 referrer 已完成领取
        if (referrer != address(0) && !hasBeenInvited[msg.sender] && hasClaimed[referrer]) {
            hasBeenInvited[msg.sender] = true;
            totalInvited += 1;
            if (totalClaimed + REFERRAL_BONUS <= cap && token.balanceOf(address(this)) >= REFERRAL_BONUS) {
                totalClaimed += REFERRAL_BONUS;
                if (!token.transfer(referrer, REFERRAL_BONUS)) revert InsufficientBalance();
                emit ReferralPaid(referrer, msg.sender, REFERRAL_BONUS);
            }
        }
    }

    /// @notice 分享截图审核通过后领取额外奖励，需后端签名
    /// @param amount 允许领取的额度（本项目中固定为 SHARE_BONUS）
    /// @param signature 由 signer 对 (user, amount, chainId, address(this)) 的 EIP-191 签名
    function claimShareBonus(uint256 amount, bytes calldata signature) external {
        if (paused) revert Paused();
        if (hasShareBonus[msg.sender]) revert AlreadyPaid();
        if (amount != SHARE_BONUS) revert InvalidSignature();
        if (_recover(msg.sender, amount, signature) != signer) revert InvalidSignature();
        if (totalClaimed + amount > cap) revert CapReached();
        if (token.balanceOf(address(this)) < amount) revert InsufficientBalance();

        hasShareBonus[msg.sender] = true;
        totalClaimed += amount;
        if (!token.transfer(msg.sender, amount)) revert InsufficientBalance();
        emit ShareBonusPaid(msg.sender, amount);
    }

    // ============ 内部 ============
    function _randomAmount(address user) internal returns (uint256) {
        uint256 seed = uint256(
            keccak256(abi.encodePacked(block.prevrandao, block.timestamp, user, nonce, address(this)))
        );
        nonce += 1;
        uint256 span = (BASE_MAX - BASE_MIN) / 1e18 + 1; // 91 个整数档位：10..100
        return BASE_MIN + (seed % span) * 1e18;
    }

    function _recover(address user, uint256 amount, bytes calldata signature) internal view returns (address) {
        bytes32 digest = keccak256(
            abi.encodePacked("\x19Ethereum Signed Message:\n32",
                keccak256(abi.encode(user, amount, block.chainid, address(this))))
        );
        if (signature.length != 65) return address(0);
        bytes32 r;
        bytes32 s;
        uint8 v;
        assembly {
            r := calldataload(signature.offset)
            s := calldataload(add(signature.offset, 32))
            v := byte(0, calldataload(add(signature.offset, 64)))
        }
        if (v < 27) v += 27;
        if (v != 27 && v != 28) return address(0);
        return ecrecover(digest, v, r, s);
    }

    // ============ 管理 ============
    function setSigner(address newSigner) external onlyOwner {
        if (newSigner == address(0)) revert ZeroAddress();
        emit SignerChanged(signer, newSigner);
        signer = newSigner;
    }

    function setPaused(bool value) external onlyOwner {
        paused = value;
        emit PausedSet(value);
    }

    /// @notice 提取剩余代币（活动结束后把没发完的取回）
    function withdraw(address to, uint256 amount) external onlyOwner {
        if (to == address(0)) revert ZeroAddress();
        if (!token.transfer(to, amount)) revert InsufficientBalance();
        emit Withdrawn(to, amount);
    }

    function transferOwnership(address newOwner) external onlyOwner {
        if (newOwner == address(0)) revert ZeroAddress();
        owner = newOwner;
    }

    /// @notice 剩余可发放额度
    function remaining() external view returns (uint256) {
        uint256 left = cap > totalClaimed ? cap - totalClaimed : 0;
        uint256 bal = token.balanceOf(address(this));
        return left < bal ? left : bal;
    }
}

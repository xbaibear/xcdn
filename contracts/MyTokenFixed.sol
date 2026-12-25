// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {ERC20Burnable} from "@openzeppelin/contracts/token/ERC20/extensions/ERC20Burnable.sol";

/**
 * 一键版：不做任何配置，Remix 里点 Deploy 就能发
 * 只需要改下面这 4 行常量（改完记得确认总量单位：这里已经是"个"，合约内部会 ×10^18）
 */
contract MyTokenFixed is ERC20, ERC20Burnable {
    // ======== 发行参数，改这里 ========
    string private constant TOKEN_NAME = "Xcloudn";
    string private constant TOKEN_SYMBOL = "Xcdn";
    uint8 private constant TOKEN_DECIMALS = 18;
    uint256 private constant TOTAL_SUPPLY = 50_000_000; // 5000 万个
    // =================================

    constructor() ERC20(TOKEN_NAME, TOKEN_SYMBOL) {
        _mint(msg.sender, TOTAL_SUPPLY * (10 ** uint256(TOKEN_DECIMALS)));
    }

    function decimals() public pure override returns (uint8) {
        return TOKEN_DECIMALS;
    }
}

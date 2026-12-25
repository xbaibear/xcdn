# Xcloudn (Xcdn) 白皮书

**版本** 1.0 ｜ **发布日期** 2026 年 12 月 25 日

---

## 摘要

Xcloudn（代币符号 **Xcdn**）是部署于 **BNB Smart Chain** 的 BEP-20 代币，总量固定 **5,000 万枚**，不设增发函数、不设管理权限、不收取交易税。

Xcloudn 定位为新一代链上体育预测平台与去中心化加密交易平台，致力于为全球用户提供安全、稳定、可验证的加密预测空间。平台将市场判断、赔率形成与结算置于链上，使每一次参与和每一次结算都留下可公开核对的记录。

本白皮书说明代币的技术规格、权限边界、验证状态、分配与空投机制，以及必须被如实披露的风险。

---

## 1. 项目定位

### 1.1 我们要解决的问题

传统预测市场依赖一个中心化主体：由它开设盘口、制定赔率、保管资金、宣布结果。参与者的信任完全建立在这个主体不作恶的前提上。一旦该主体改规则、冻结账户或拒绝兑付，参与者没有任何可执行的救济手段。

Xcloudn 的思路是把这些环节交给合约：

- **规则**写入代码，而不是写在条款里
- **资金**由合约托管，而不是由平台代收
- **结果与结算**在链上留痕，任何人都能独立复核

### 1.2 平台形态

Xcloudn 面向两个方向：

1. **链上体育预测**——以真实体育赛事为标的，参与者对未来结果表达判断，判断正确者获得相应回报
2. **去中心化加密交易**——为生态内的价值流转提供无需许可的交易场所

需要明确的是：**平台的完整产品能力处于持续建设阶段**，本白皮书描述的是平台定位与技术路线，不代表所有功能均已上线。任何已上线能力的判断，应以平台实际页面与链上数据为准。

### 1.3 为什么选择 BNB Smart Chain

| 维度 | 说明 |
|---|---|
| 交易成本 | 单笔 gas 通常低于 0.01 美元，适合高频的小额预测行为 |
| 确认速度 | 出块约 3 秒，接近实时体验 |
| 生态成熟度 | PancakeSwap 等基础设施完备，流动性与工具链齐备 |
| 可验证性 | 区块浏览器公开透明，任何人都能复核合约行为 |

---

## 2. 代币规格

| 项目 | 内容 |
|---|---|
| 代币名称 | Xcloudn |
| 代币符号 | Xcdn |
| 代币标准 | BEP-20 |
| 所在网络 | BNB Smart Chain（Chain ID 56） |
| 合约地址 | `0xba08f4E6aAa82C2BB1f1c24C1E49DbAFb3DD38Cd` |
| 小数位 | 18 |
| 总量 | 50,000,000 枚（固定） |
| 增发 | 无 |
| 交易税 | 0% |
| 转账限制 | 无 |
| 管理权限 | 无 owner、无 pause、无黑名单 |
| 可销毁 | 是（持有人可自行销毁自己的代币） |

---

## 3. 权限边界：这枚代币没有后门

代币合约在部署时不保留任何特权。以下能力**在代码层面不存在**，不是"团队承诺不用"，而是"想用也没有"：

| 常见后门 | 本代币 |
|---|---|
| 增发（mint） | ❌ 不存在该函数 |
| 暂停交易（pause） | ❌ 不存在该函数 |
| 冻结账户 / 黑名单 | ❌ 不存在该函数 |
| 修改交易税率 | ❌ 合约内无税率逻辑 |
| 更换管理员（owner） | ❌ 部署时未设置 owner |
| 阻止卖出（ honeypot ） | ❌ 买卖对称，无限制逻辑 |

合约仅继承 OpenZeppelin 标准实现，额外能力只有一项：**持有人可销毁自己持有的代币**（`burn` / `burnFrom`），用于减少总量。

### 3.1 这意味着什么

- 团队**无法**增发稀释持有人
- 团队**无法**在下跌时冻结任何人的资产
- 团队**无法**临时提高交易税
- 同时，团队**也无法**在合约出错时紧急停机

最后一条是这类设计的代价，我们接受它：**牺牲管理灵活性，换取可预期的规则。**

---

## 4. 合约验证

合约源码已通过第三方验证服务 **Sourcify** 完成验证，结果为完全匹配：

| 项目 | 内容 |
|---|---|
| 验证服务 | Sourcify |
| 匹配等级 | creationMatch = exact_match，runtimeMatch = exact_match |
| Match ID | 63675064 |
| 编译器 | solc 0.8.26+commit.8a97fa7a |
| 优化设置 | optimizer enabled，runs = 200 |
| EVM 版本 | paris |
| 开源协议 | MIT |

任何人都可以用本仓库 `verification/standard-json-input.json` 中的完整输入，在相同编译器下重编译，并得到与链上完全一致的字节码。**这不依赖任何一方的声明，只依赖数学。**

---

## 5. 分配与流通

代币在部署时**一次性全额铸造**，不存在后续解锁、线性释放或团队预留释放计划——因为合约没有增发能力，总量从第一天起就是 5,000 万枚。

当前持币结构以链上数据为准，任何人可通过区块浏览器独立查询代币持有人分布：
`https://bscscan.com/token/0xba08f4E6aAa82C2BB1f1c24C1E49DbAFb3DD38Cd#balances`

Xcloudn 未进行任何形式的私募、公募或融资。**没有投资人，没有机构份额，没有锁仓承诺。**

在计划层面，总量的 75%（37,500,000 枚）将用于社区空投，详见第 6 章；剩余部分由项目方持有，用于 PancakeSwap 流动性做市与后续运营支出。计划与链上实时持币结构可能不一致，**以链上数据为准**，本节的计划不构成任何持仓承诺。

---

## 6. 空投计划

### 6.1 总量

空投池共 **37,500,000 枚**，占总量 **75%**。

这是刻意的选择：Xcloudn 没有私募、没有机构份额、没有团队锁仓，绝大部分代币的最终归宿就是社区。留在项目方手中的部分主要用于流动性做市与后续运营。

### 6.2 参与规则

| 行为 | 奖励 |
|---|---|
| 首次领取 | 随机 **10 – 100 枚** |
| 邀请一位用户完成首次领取 | 邀请人额外 **+20 枚** |
| 分享活动并提交截图，经人工审核通过 | 额外 **+50 枚** |

每人每个地址仅可领取一次。随机数额由链上随机数生成，不可人为指定。分享奖励需由审核方签发一次性凭证，未通过审核无法领取。

按人均约 55 枚（10–100 的中位区间）估算，75% 的空投池可覆盖约 60 万个独立地址；实际覆盖数量取决于随机结果与邀请、分享奖励的占比。

### 6.3 发放方式

空投由一枚独立的发放合约执行，与代币合约完全分离——代币合约本身没有增发、冻结或转账限制，空投合约只负责按规则把已经转入的 Xcdn 发出去：

| 项目 | 内容 |
|---|---|
| 合约源码 | 本仓库 `contracts/XcdnAirdrop.sol` |
| 发放上限 | 硬编码 37,500,000 枚，发满即停 |
| 管理员权限 | 仅可设置审核签名者、暂停活动、提取未发完的余额 |
| 领取记录 | 链上公开，任何地址是否已领取可独立查询 |

管理员权限无法凭空发币，也无法修改已发放记录。活动结束后未发完的部分可取回，不会被锁死。

### 6.4 防刷原则

空投的存在意义是让代币到达真实用户手中，而不是制造地址数量。因此：

- 同一地址不可重复领取
- 同一设备 / 同一 IP 的高频领取将被限制
- 截图审核环节设置的目的是识别真实分享行为，而非形式化打卡
- 发现批量脚本刷取时，相关地址的额度将被回收

完整规则与实时进度见：`https://algo.xcloudn.com/token/airdrop/`

---

## 7. 流动性

| 项目 | 内容 |
|---|---|
| 交易场所 | PancakeSwap V2 |
| 交易对 | Xcdn / WBNB |
| 交易对地址 | `0xE8937E15E2a005Ac4C02300c6066296bB3588859` |
| 流动性提供 | 由项目方提供，LP 代币全额持有 |

**如实披露**：当前流动性规模较小，价格对大额交易的敏感度较高，单笔交易可能产生显著滑点。这直接影响交易的执行价格与体验。流动性将随项目推进逐步补充，但**没有任何形式的承诺或时间表**。

---

## 8. 路线图

### 阶段一 · 基础设施（已完成）

- [x] 代币合约开发与测试
- [x] BNB Smart Chain 主网部署
- [x] 合约源码验证（Sourcify exact match）
- [x] PancakeSwap V2 流动性池建立
- [x] 代币信息提交至 Trust Wallet 资产库
- [x] 官方站点上线

### 阶段二 · 社区与流通（进行中）

- [ ] 空投系统上线与发放
- [ ] 价格数据平台收录（DexScreener、GeckoTerminal 等）
- [ ] 流动性规模补充
- [ ] 社区渠道建设

### 阶段三 · 产品（规划）

- [ ] 平台预测功能迭代
- [ ] 生态应用接入
- [ ] 治理机制设计

> 路线图表达的是方向，不是承诺。任何阶段的具体时间与内容，可能因技术、合规或市场原因调整。

---

## 9. 风险披露

本节不是免责套话，是需要被认真阅读的部分。

**流动性风险。** 当前流动性池规模极小。任何规模的买卖都可能造成剧烈的价格变动。账面市值与实际可变现价值之间存在显著差异，这一点可以通过直接查看池子储备自行验证。

**价格波动风险。** 代币价格由 AMM 公式自动形成，无做市商、无价格保护机制。价格可能在极短时间内大幅波动。

**无背书风险。** Xcloudn 无融资、无机构投资、无交易所背书。项目不受任何监管机构批准或监督。

**技术与合约风险。** 尽管合约已通过验证且不含管理权限，但智能合约仍可能存在未被发现的缺陷，或所在公链本身面临技术风险。

**监管风险。** 加密资产在不同司法辖区的法律地位不同。部分地区的用户可能不被允许参与，用户需自行确认所在地法律是否允许。

**非投资建议。** 本白皮书仅为技术与机制说明，不构成任何形式的投资建议、要约或承诺。任何决策应基于独立判断与自身风险承受能力。

---

## 10. 链接

| 渠道 | 地址 |
|---|---|
| 官方网站 | https://algo.xcloudn.com/token/ |
| 空投页面 | https://algo.xcloudn.com/token/airdrop/ |
| 区块浏览器 | https://bscscan.com/token/0xba08f4E6aAa82C2BB1f1c24C1E49DbAFb3DD38Cd |
| 合约验证 | https://sourcify.dev/#/lookup/0xba08f4E6aAa82C2BB1f1c24C1E49DbAFb3DD38Cd |
| X（推特） | https://x.com/xqxqweb |

---

## English Summary

**Xcloudn (Xcdn)** is a BEP-20 token deployed on BNB Smart Chain with a fixed supply of 50,000,000 tokens.

The project positions itself as a next-generation on-chain sports prediction platform and a decentralized crypto trading venue, aiming to provide global users with a secure, stable and verifiable environment for crypto prediction.

The contract carries **no owner, no mint function, no pause, no blacklist and no transfer tax**. The only privileged-free capability is self-burn (`burn` / `burnFrom`). The deployed bytecode has been verified on Sourcify with exact match on both creation and runtime.

An airdrop of **37,500,000 XCDN (75% of total supply)** is allocated to the community: 10–100 tokens randomly per claimant, +20 for a successful referral and +50 for a verified share campaign submission. Distribution runs through a separate, dedicated airdrop contract (`contracts/XcdnAirdrop.sol`) with a hard cap of 37.5 million tokens; the token contract itself remains unchanged, with no mint, no pause and no blacklist.

**Risk disclosure:** current liquidity is limited and price sensitivity to trade size is high. Xcloudn has no funding, no institutional backing and no exchange endorsement. This document is a technical description, not investment advice.

---

*本文档描述的是 Xcloudn 当前的技术状态与设计意图，可能随项目推进更新。所有链上数据以 BNB Smart Chain 实际记录为准。*

# Xcloudn (Xcdn)

Xcloudn（代币符号 **Xcdn**）是部署于 BNB Smart Chain 的 BEP-20 代币，总量固定 5,000 万枚，不设增发、不设管理权限、不收取交易税。

Xcloudn 定位为新一代链上体育预测平台与去中心化加密交易平台，致力于为全球用户提供安全、稳定、可验证的加密预测空间。

## 代币信息

| 项目 | 内容 |
|---|---|
| 名称 / 符号 | Xcloudn / Xcdn |
| 标准 / 网络 | BEP-20 / BNB Smart Chain（Chain ID 56） |
| 合约地址 | `0xba08f4E6aAa82C2BB1f1c24C1E49DbAFb3DD38Cd` |
| 总量 | 50,000,000（固定，无 mint） |
| 精度 | 18 |
| 交易税 | 0% |
| 管理权限 | 无 owner、无 pause、无黑名单 |
| 可销毁 | 是（持有人可销毁自己的代币） |

## 权限边界

合约仅继承 OpenZeppelin 的标准实现，**不存在**以下函数：增发、暂停、黑名单、冻结、税率修改、owner 转移。额外能力只有 `burn` / `burnFrom`（持有人销毁自己的代币）。

这意味着团队无法增发稀释持有人，无法冻结任何人的资产，也无法临时提高交易税——同时也无法在合约出错时紧急停机。我们用管理灵活性换取了规则的确定性。

## 合约验证

合约源码已通过 [Sourcify](https://sourcify.dev/#/lookup/0xba08f4E6aAa82C2BB1f1c24C1E49DbAFb3DD38Cd) 验证，creationMatch 与 runtimeMatch 均为 **exact_match**（Match ID 63675064）。

| 编译参数 | 值 |
|---|---|
| 编译器 | solc 0.8.26+commit.8a97fa7a |
| 优化 | enabled，runs = 200 |
| EVM 版本 | paris |
| 协议 | MIT |

任何人都可用 `verification/standard-json-input.json` 在相同编译器下重编译，并得到与链上完全一致的字节码。

## 仓库结构

```
.
├── WHITEPAPER.md                       白皮书（中文，含英文摘要）
├── WHITEPAPER.pdf                      白皮书 PDF 版
├── contracts/MyTokenFixed.sol          实际部署的合约源码
└── verification/standard-json-input.json   可复现链上字节码的完整编译输入
```

## 流动性

| 项目 | 内容 |
|---|---|
| 交易场所 | PancakeSwap V2 |
| 交易对 | Xcdn / WBNB |
| 交易对地址 | `0xE8937E15E2a005Ac4C02300c6066296bB3588859` |

**如实说明**：当前流动性规模较小，单笔交易可能产生显著滑点。流动性将随项目推进逐步补充，但没有任何时间表或承诺。

## 链接

| 渠道 | 地址 |
|---|---|
| 官方网站 | https://algo.xcloudn.com/token/ |
| 空投页面 | https://algo.xcloudn.com/token/airdrop/ |
| 区块浏览器 | https://bscscan.com/token/0xba08f4E6aAa82C2BB1f1c24C1E49DbAFb3DD38Cd |
| Sourcify 验证 | https://sourcify.dev/#/lookup/0xba08f4E6aAa82C2BB1f1c24C1E49DbAFb3DD38Cd |
| X | https://x.com/xqxqweb |

## 风险提示

本仓库仅为技术与机制说明，不构成任何形式的投资建议、要约或承诺。加密资产价格波动剧烈，当前流动性有限，参与者可能损失全部本金。Xcloudn 无融资、无机构背书、未获任何监管机构批准。请自行确认所在地法律是否允许参与。

## License

[MIT](LICENSE)

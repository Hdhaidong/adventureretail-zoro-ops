# Adventureretail Zoro Ops Agent（v1.0 完整运营）

**Zoro 运营官** —— 美国 Zoro 渠道的**完整运营 Agent**。
= **Adventureretail Agent 标准底座** + `zoro-ops` v1.0 技能 + 渠道事实。

| 项 | 值 |
|---|---|
| 底座 | `Hdhaidong/adventureretail-agent`（无业务 · 原生自研 agent） |
| 技能 | `zoro-ops` **v1.0**（21 模块完整运营） |
| 业务事实源 | `Hdhaidong/adventureretail-skills` |
| 渠道特性 | 工具/MRO 与机械配件长尾（Grainger 系）；工业品认证/参数纪律优先；平台规则 ⬜ 待核。 |

## 本仓内容

| 文件 | 说明 |
|---|---|
| `SKILL.md` | 角色 / 21 模块索引 / 契约 / 流程 / 已核验事实 / 红线 |
| `templates/modules.md` | **21 模块完整 SOP**（目标 → 输入 → 步骤 → 输出模板 → 检查清单 → 禁止） |
| `channels/zoro.md` | 渠道事实（底稿 2026-10-03；未在线复核） |
| `examples/e2e-zoro-ops-pack.md` | 端到端样例 |
| `pack.json` / `VERSION` | 1.0.0 |

## 已核验事实（底稿 2026-10-03）

- 平台：Zoro（Grainger 系，工具/MRO）（ecom-ops-us channels.md · 2026-10-03）
- 定位：机械配件补 Zoro/Grainger（长尾工业品）（同上）

## 数据缺口（⬜）

费率 ⬜ · 入驻/供应商计划入口 ⬜ · 品类与认证要求 ⬜ · 目录/属性规范 ⬜ · 物流/退货 ⬜ · 广告 ⬜ · 大促日历 ⬜

## 红线

半自动（不注册/不进后台/不投放/不持凭据，后台操作写人工执行清单）；数据纪律（来源+核验日期+UNVERIFIED 显式）；不宣称已上线；不承诺过审/流量；⬜ 禁报价；写边界仅工作区 markdown。

**公开发布 · 可自行下载 · 未签名（无代码签名证书）**

## 数据抓取（2026-12-15）

- 链接清单：`data/links.zoro.csv`（candidate，需人工核实）
- 抓取：`powershell -ExecutionPolicy Bypass -File scripts\fetch-links.ps1 -Keyword "xxx"` → `data\snapshots\<日期>\` + `status.csv`（公开页、低频、无登录、无凭据）

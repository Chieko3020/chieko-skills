# Third-Party Notices

本仓库的 `third_party/` 目录再分发以下上游内容，各目录保留原始许可文件或来源说明。

## matt-skills-with-to-goal

- 路径：`third_party/matt-skills-with-to-goal/`（11 个技能：grill-me、grilling、grill-with-docs、domain-modeling、to-spec、to-tickets、spec-executor、code-review、tdd、codebase-design、roundtable）
- 上游：https://github.com/tt-a1i/matt-skills-with-to-goal
- 更上游：https://github.com/mattpocock/skills（v1.3.2，MIT，© Matt Pocock）
- 许可：MIT（见该目录 `LICENSE`）
- 说明：上游共 23 个 promoted skills，此处收录本仓库技能实际引用与传递依赖的 11 个，未做内容修改。

## humanizer-zh

- 路径：`third_party/humanizer-zh/`
- 上游：https://github.com/op7418/humanizer-zh
- 许可：MIT（见该目录 `LICENSE`，© 歸藏）

## humanizer-zh-next

- 路径：`third_party/humanizer-zh-next/`
- 上游：https://github.com/Hyacehila/humanizer-zh-next
- 许可：MIT（见该目录 `LICENSE`）；其自身还基于 `op7418/humanizer-zh` 与 `blader/humanizer`，见该目录 `THIRD_PARTY_NOTICES.md`

## pstack

- 路径：`third_party/pstack/`（10 个技能：`how`、`why`、`unslop`、`poteto-teach`、`blast-radius`、`arena`、`benchmark-checklist`、`bro`、`in-your-own-words`、`typescript-best-practices`）
- 上游：https://github.com/cursor/plugins（`pstack` 插件，0.15.51，commit `6e5454d`）
- 许可：MIT（见该目录 `LICENSE`）
- 说明：基于 2026-12-21 快照的最小适配版。部分技能把 Cursor 专用工具/路径改写为宿主无关能力，并在 `references/principles.md` 内嵌被引用的 pstack 原则；按触发策略附带 `agents/openai.yaml`；pstack 的 `teach` 改名为 `poteto-teach` 以避开已有同名技能。

## demolab

- 路径：`third_party/demolab/`（`gemini-frontend-design`）
- 上游：https://github.com/google-gemini/demolab（commit `482f4ef`）
- 许可：Apache-2.0（见该目录 `LICENSE`）
- 说明：技能正文未修改。

## modern-web-guidance

- 路径：`third_party/modern-web-guidance/`（`modern-web-guidance` 技能及 `guides/` 语料）
- 上游：https://github.com/GoogleChrome/modern-web-guidance（commit `f86bda7`）
- 许可：Apache-2.0（见该目录 `LICENSE`）
- 说明：在 `SKILL.md` 增加本地 `guides/` 的离线 fallback 说明，其余内容未修改。

## wangchu-reporting

- 路径：`third_party/wangchu-reporting/`（技能本体在 `skill/SKILL.md`）
- 上游：https://github.com/Terencesun/wangchu-reporting（commit `5d27416`）
- 许可：MIT（见该目录 `LICENSE`，© 2026 TerenceSun）
- 说明：保留上游目录结构（`skill/`、`assets/`、`evals/`、`scripts/`），未修改内容。

## 方法论参考（未再分发其内容）

求职链路重构时参考过以下项目的方法论，相关结构已按中立写法重写，**仓库不包含其原文**：

- [spontaneousai/job-hunt-copilot](https://github.com/spontaneousai/job-hunt-copilot)：讲稿的五段结构、项目录入流程；其仓库无 LICENSE 文件，README 声明 MIT。
- [breaker505/resumify](https://github.com/breaker505/resumify)（MIT，© 鱼跃厂长）：实习提炼报告的七段结构。

## 未随仓库分发的外部技能

- `interview-skills`（https://github.com/jennifer88huang/interview-skills）：上游**没有 LICENSE 文件**，按默认版权保留处理，因此本仓库不包含其内容。`job-interview` 使用自持的 `references/interview-protocol.md`，不依赖它。
- `dsh-deploy` / `dsh-update`：本机部署运维技能，含环境细节，不对外分发。

## 自有内容

除 `third_party/` 外的所有技能、文档与脚本：MIT，© 2026 Chieko3020。

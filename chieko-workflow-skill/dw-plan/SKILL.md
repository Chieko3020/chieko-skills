---
name: dw-plan
description: "规划阶段（DW）：先读现行规范与仓库事实，再质询、落 ADR、冻结 SPEC READY，并按独立验收单元拆工单。"
disable-model-invocation: true
---

# dw-plan — 规划阶段

把模糊请求变成可开工的验证单元：**意图 → 质询与决策 → 冻结 SPEC → 工单**。本阶段只读探索和写规划产物，不改产品代码。

## 默认产物布局

先看当前项目的 `docs/README.md`、`AGENTS.md` / `CLAUDE.md` 和已有目录结构有没有明确的文档约定；有就遵循它。没有时采用 DW 默认标准布局：

- 根：`SPEC.md`（当前冻结 SPEC）、`RECEIPT.md`、`CONTEXT.md`（术语与边界）；根 `docs/README.md` 是文档索引；
- `docs/需求与设计/`：需求、架构、技术设计、意图；`docs/规范/`：现行规范；`docs/契约与来源/`：契约和来源证据；
- `docs/adr/NNNN-短标题.md`：ADR；`docs/交付/`：工单、进度、评审、交付与交接记录；
- `docs/归档/YYYY-MM-DD-<name>/`：历史快照，仅追溯，不作现行依据。

只创建这次需要的内容；新增文档登记到 `docs/README.md`。**只有项目禁止或默认路径确实不可用时**，才把本任务产物放到项目根 `.dw/<task-id>/`，并在回复中说明降级原因。

## 开始前：读当前规则

先读当前仓库的 `AGENTS.md` / `CLAUDE.md` 指引（如有）、有效文档索引、任务相关的需求/架构/技术文档和既有 SPEC/ADR；查分支、HEAD、目标基线和工作区状态。把**现行规则**与**未来目标**分开，记下依据路径、版本和日期。

规则冲突时按以下顺序处理：

1. 用户在当前任务中的明确决定和授权；
2. 有效 SPEC、需求与架构中已确认的边界；
3. 当前生效的规范；
4. 工单、执行回执、历史验收记录；
5. 归档：只供追溯，没有规范效力。

查得到的事实不要问用户。把仍需用户决定的分支逐项编号；不要用“合理默认”跳过会改变范围、风险或验收的决策。

> 若本流程要用的辅助 skill 在当前运行时只能由用户调用，就在回复里给出下一条准确的 `/命令` 并等待用户接力；不要把未执行的调用写成已完成。

## 1. 形成意图

先写一份可版本化的意图（可放在 SPEC 的同等段落，或按仓库惯例单列）：**问题/现状、预期结果、受影响的人与系统、约束和非目标、已知证据与开放问题**。用可观察的结果代替“大幅优化”“更好用”这类形容词；不知道就写未知。

先读已有参考文档，再做质询。有文档或需要把术语、ADR 一起沉淀时，用已安装的 `grill-with-docs` 工作法；否则用 `grill-me` / `grilling`。质询至少覆盖：

- 问题边界：做什么、不做什么、现有行为是什么；
- 用户故事与可观察的验收；
- 兼容性、依赖、跨仓边界和回退；
- 隐私、权限、安全、数据迁移等风险；
- 性能、可靠性、可维护性等非功能要求；
- 哪些选择要实验才能定，哪些必须由用户拍板。

**完成条件：** 所有会改变范围、验收或风险的未决问题都有编号和明确处理结果；纯事实问题已从仓库或文档查到，不再拿来问用户。

## 2. 决策落盘

影响范围、架构、公开契约、数据、权限/合规、验收门槛、技术选型或交付流程的决定，在实施前写成 ADR。通用格式：放 `docs/adr/NNNN-短标题.md`，四位编号递增，一篇只回答一个决策问题；仓库已有自己的 ADR 位置或模板时遵循它。状态只能是**提议 / 已接受 / 已替代 / 已拒绝**：

- 只有用户明确选择后才能标为“已接受”；代理的建议和未回复的推断只能是“提议”；
- 不重写既有 ADR；决定变化时新建一篇并记录替代关系；
- 至少写明状态、日期、决策者、范围、脱敏来源、背景、候选方案、明确决策、约束与后果、未决项与验证、证据和替代关系；格式参考 `references/adr-template.md`；
- 证据只用脱敏后的会话、工单、PR 或回执标识。

仓库没有既有 ADR 模板时，直接用 `references/adr-template.md` 和上面的默认路径。

**完成条件：** 每个实质决定都有位置（ADR 或 SPEC 段落）、状态、决定者、依据和未决项。

## 3. 起草 SPEC

按已安装的 `to-spec` 工作法整理 `SPEC.md` 草案，但以当前仓库的权威载体为准（仓库文件或用户指定的 issue，不要假定所有项目都发布到外部 tracker）。记录 SPEC 的位置、版本和它对应的基线。SPEC 至少包含：

- **Problem Statement / Solution / User Stories**；
- **Acceptance Criteria**：可编号、可观察、每条都有验证方式；
- **Scope / Non-goals**、受影响组件与跨仓依赖；
- **Test seam**：优先既有、尽量最高层、默认一个；
- **Risk**：按仓库的风险分类；写清高风险触发项；
- **Evidence requirements**：哪些能自动验证，哪些需要特定环境、设备或真实服务；
- **External authority**：commit、push、开或更新 PR、请求审查/批准、合并、合并后验证、同步与清理 worktree/分支、部署、发布、改 tracker、写数据，逐项写“允许 / 不允许”，默认不允许；
- **Current gates**：只写这个仓库当前已启用的门禁；未来目标另列，不得写成已通过；
- **Decisions**：已确认决定及其来源；未决项必须为空；
- **Review**：独立审查者/审查模型的要求（按仓库当前规则，不自行降级）。

这一步只形成 SPEC 草案，**先不要发 SPEC READY**：先把独立验收单元拆成工单，拿到用户确认，再把工单编号和下一个可执行的工单填进最终 READY 块。

## 4. 按独立验收单元拆工单

每个可独立验收的需求、缺陷或调查都对应一个工单。用已安装的 `to-tickets` 工作法拆分；只有一个单元时就只建这一张工单，不为拆而拆。

- **一个工单 = 一个可独立验收的单元**：窄但完整、可单独演示或验证的 tracer bullet；写明 `Blocked by` 和验收条件；
- **不按提交次数、层或技术步骤机械拆**；同一验收单元内的小改动留在同一工单；
- 工单应写明意图、范围、非目标、依赖、基线、验收编号和验证证据；跨仓依赖写清仓库、提交、产物摘要和验证顺序；
- 每个独立工单从最新目标基线有自己的分支、worktree 和会话；共享文件、生成物、Issue、PR 或分支资源时，由主会话指定顺序或唯一写入者；
- 先把拆票提案给用户确认，再发布到既有项目工单系统；本地文件工单默认写 `docs/交付/<task>-工单.md`（项目已有工单文件位置就遵循它）。

没有外部工单系统时用上述默认工单文件；若该布局不可用，再落到 `.dw/<task-id>/tickets/<NN>-<slug>.md`，同时说明原因。不要把运行记录当成必须提交的产物，除非仓库规则要求。

用户确认拆分并得到工单编号后，回到 SPEC 草案，填入 Ticket(s) 与工单进度来源。**不要把一个会过期的 Next ticket 写进冻结块**：当前下一个工单由实时状态决定。有工单系统时以工单状态和 `Blocked by` 为准；否则默认写 `docs/交付/<task>-进度.md` 或工单文件的 `Status`；默认布局不可用时才用 `.dw/<task-id>/progress.md`。`dw-execute` 每次只选一张未完成且所有阻塞边都满足的工单；如果候选不唯一或状态不明，让用户指定。**多个工单时不要发一个让执行器实现整份 SPEC 的 route。**

## 5. 冻结 SPEC READY

工单已确认并取得编号、所有决定已确认后，才在 SPEC 末尾写以下索引（不重复整份 SPEC）：

```text
SPEC READY

- Status: ready for implementation
- Source: <SPEC file or issue URL/path and version>
- Repository: <repo>
- Baseline: <branch and commit SHA>
- Test seam: <agreed behavior seam>
- Non-goals: <explicit exclusions>
- External authority: <commit, push, PR, review/approval, merge, post-merge verification, worktree sync/cleanup, deploy, release, tracker, data>
- Current gates: <enabled checks from the repo's live rule/config>
- Tickets: <one or more ticket ids — every independently verifiable unit has one>
- Ticket progress source: <tracker or local progress file / ticket Status field>
- Review route: <required independent reviewer and model split>
- Next route: dw-execute
```

只要还有未解决的产品决策、ADR 未获用户接受、必需信息缺失、工单未确认，或存在仍会改变验收的分支，就输出 `SPEC NOT READY` 并列出缺项，不发 READY。READY 块是完整 SPEC 的索引，不替代正文；SPEC 本身和工单必须彼此可追溯。

**完成条件：** SPEC 的每个字段都有内容，所有目标都有验收编号，所有外部动作都有允许/不允许的授权，Next route 可判定。

## 最终回复

给出：SPEC 的路径、已确认的 ADR/决定、工单及其依赖关系、仍缺的授权或未决项（如果有）、下一条要运行的 `/命令`。不要在本阶段写产品实现或提交代码。

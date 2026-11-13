---
name: dw-plan
description: "规划阶段：质询需求，冻结 SPEC。先询问是否有参考文档，调用 grill-with-docs/grill-me，然后 to-spec 产出 SPEC.md。"
disable-model-invocation: true
---

# dw-plan — 规划阶段

将模糊需求转化为冻结的 `SPEC.md`。**本阶段只做决策，不写代码。**

## 依赖

- `/grill-with-docs` — 带文档参考的质询
- `/grill-me` — 需求质询
- `/to-spec` — 冻结 SPEC
- `/to-tickets` — 拆分工单（可选，`--full` 模式）

## 流程

### 1. 询问参考文档

问用户：是否有需求文档、PRD、技术方案、竞品分析等参考资料？

- 有 → 调用 `/grill-with-docs` 参考文档进行质询
- 无 → 直接进入下一步

### 2. 质询需求

调用 `/grill-me` 对需求进行质询。核心目标：

- 确认问题边界（什么做、什么不做）
- 确认用户故事和验收条件
- 确认技术约束和依赖
- 确认非功能需求（性能、安全、可扩展性）

反复质询直到没有未解决的决策分支。

### 3. 冻结 SPEC

调用 `/to-spec` 产出 `SPEC.md`，确保末尾包含 `SPEC READY` 块：

```text
SPEC READY

- Status: ready for implementation
- Source: <path to SPEC.md>
- Repository: <repo path>
- Baseline: <current branch/commit>
- Test seam: <agreed behavior seam>
- Non-goals: <explicit exclusions>
- External authority: <commit, push, review, deploy permissions>
- Next route: dw-execute
```

### 4. `--full` 模式

在 grill-me 之后额外调用 `/to-tickets` 将工单拆分，适用于大型复杂需求。

## 产物

- `SPEC.md` — 冻结的需求规格，含 `SPEC READY` 块
- 可选：`tickets/` — 拆分后的工单（`--full` 模式）
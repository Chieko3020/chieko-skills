---
name: dw-review
description: "评审阶段：对照 SPEC 验收代码变更。支持单 Agent 自审或并行多 Agent 圆桌评审。"
disable-model-invocation: true
---

# dw-review — 评审阶段

对照 `SPEC.md` 逐条验收代码变更，输出评审报告。支持两种模式。

## 依赖

- `/code-review` — 代码审查技能
- `/roundtable` — 多 Agent 圆桌评审（可选，`--multi` 模式）
- `subagent_fork` 工具 — 多 Agent 并行评审（可选）

## 流程

### 1. 读取文档

- 读取 `SPEC.md`，提取验收条件清单
- 读取 `RECEIPT.md`，提取执行摘要

### 2. 对照验收

逐条检查验收条件：

1. 找到对应的代码变更证据
2. 验证功能是否按 SPEC 描述工作
3. 标记 pass/fail/not-applicable

### 3. 代码审查

调用 `/code-review` 对代码变更进行全面审查，关注：

- 是否遵循项目约定和架构
- 是否有安全漏洞
- 是否有性能问题
- 测试覆盖率是否充足
- 是否有不必要的复杂性

### 4. 输出评审报告

```text
DEV WORKFLOW REVIEW

- Spec: <path>
- Acceptance criteria:
  - [x] <条件1> — 通过（证据：<...>）
  - [ ] <条件2> — 未通过（原因：<...>）
  - [x] <条件3> — 通过
- Code review findings:
  - P0: <必须修复的问题>
  - P1: <建议修复的问题>
  - P2: <可选的改进>
- Merge recommendation: approve / changes-requested / blocked
- Summary:
```

## 可选：`--multi` 多 Agent 圆桌模式

当需要多角度审查时，使用 `subagent_fork` 创建多个子会话并行审查：

1. 每个子会话独立运行 `/code-review`
2. 主会话收集所有子会话的评审结果
3. 调用 `/roundtable` 汇总对比，输出最终报告

多 Agent 模式适用于：大型 PR、安全敏感变更、架构级改动。
---
name: dw-execute
description: "执行阶段：读取 SPEC READY，用 subagent_fork 创建隔离子会话执行实现，回传 EXECUTION RECEIPT。子会话可使用全部工具并可提问。"
disable-model-invocation: true
---

# dw-execute — 执行阶段

读取冻结的 `SPEC.md`，用 `subagent_fork` 创建隔离的执行子会话，子会话实现完成后回传 `EXECUTION RECEIPT`。

**DSH 优势**：子会话是真正的 fork——有独立上下文、可使用全部工具、可提问、可持久化运行。

## 依赖

- `subagent_fork` 工具 — 创建 fork 子会话
- `subagent_control` 工具 — 管理子会话生命周期
- `spec-executor` 技能 — 子会话内的执行器

## 流程

### 1. 验证 SPEC

1. 找到最近的 `SPEC.md` 文件
2. 确认末尾包含 `SPEC READY` 块
3. 提取：完成标准、验收条件、仓库路径、基线、测试 seam、权限边界
4. 如果 SPEC 不完整或未就绪，停止并告知用户

### 2. 创建 fork 子会话

使用 `subagent_fork` 工具创建隔离的执行子会话：

```
subagent_fork(
  toolName: "subagent_fork",
  input: {
    spec: "<SPEC.md 完整内容>",
    specPath: "<SPEC.md 路径>",
    repo: "<仓库路径>",
    baseline: "<当前基线>"
  },
  instruction: "严格按照 SPEC 实现。运行 /spec-executor 完成开发、测试和代码审查。完成后返回 EXECUTION RECEIPT。"
)
```

子会话获得：
- 完整工具链（bash、fs、web、search 等）
- 独立上下文，不会污染主会话
- 可向用户提问（当需要决策时）
- 可持久化运行（长时间构建不受限）

### 3. 监控子会话

子会话运行期间，定期检查状态：

- 使用 `subagent_control(status)` 查看子会话进度
- 子会话可向用户提问，主会话转发
- 子会话完成后自动回传结果

### 4. 接收 Receipt

子会话完成后提取 `EXECUTION RECEIPT`，保存到 `RECEIPT.md`：

```text
SPEC EXECUTION RECEIPT

- Conclusion: completed / partially completed / blocked
- Spec source: <path>
- Acceptance criteria: <each criterion with pass/fail and evidence>
- Main changes: <summary>
- Changed files: <list>
- Validation results: <test output>
- Review findings:
- Not validated or not executed:
- Risks and remaining work:
- Planning-thread decision needed:
- External effects: <push, deploy, tracker, data>
- Goal / spec quality: <accurate / criteria-too-vague / criteria-wrong / missing-constraint / over-scoped>
```

### 5. 处理异常

- **子会话提问**：转发给用户，用户回答后继续
- **子会话失败**：保存失败日志，询问用户是否重试或调整 SPEC
- **上下文溢出**：子会话太大时，建议用 `to-tickets` 拆分后再执行

## 设计原则

- 主会话不做实现，子会话不做决策
- 子会话的 SPEC 是最终权威，不引入新需求
- 子会话可提问，但仅限 SPEC 中未覆盖的决策点
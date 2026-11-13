# 模拟面试记录保存与完整性校验

## 核心教训（本类会话曾犯过的错）

**绝不要口称"面试记录已保存"却未真正写文件。** 有一次完整的 18 题面试，每轮结束都回复"面试记录已保存"，但 `interview/` 目录实际是空的——直到用户要求"检查确保面试记录完整"才暴露。

原因：把"说一句已保存"当成了"真的保存了"。这是自报状态，不是验证状态。

## 正确的记录纪律

1. **每答完一题 → 立刻 write_file 落盘**，不是攒到最后一起写。
2. 落盘成功（工具返回 success）之后，才在回复里说"已保存"。
3. 记录要包含四段：问题 / 用户回答 / 评价反馈（✅优点 + ❌错误 + 参考答案）。
4. **深度追问同样要记录**——面试里最有价值的往往是追问环节（如「这个并发问题还有哪些触发场景」「换一种实现为什么就不会出问题」「协议细节在什么时机约定」）。这些如果只口头回答不落盘，等于丢了最精华的复习内容。
5. 系统复习（如"C++ 锁与同步机制全面复习""AI 九讲"）要么单独成文档，要么在记录里明确指向。

## 收尾完整性校验

面试结束后，用会话记录对照核查是否漏题：

- 若你的 harness 能导出会话（例如 Hermes 的 `hermes sessions export --format jsonl`、DSH 的会话 JSONL 日志），导出后对照消息列表核查。
- 导出物格式因工具而异：Hermes 的 jsonl 是单个 JSON 对象（顶层含 `messages` 数组、`message_count`、`source`、`model`），用 `json.load` 解析，不要逐行 `json.loads`。

```python
import json
data = json.load(open(path))
messages = data['messages']

# 统计角色分布，确认 user/assistant/tool 数量合理
# 抓取 assistant 消息里的题目标题，核对题数是否齐全
# 逐条核对 user 消息中的追问、复习请求是否都已落盘
```

**关键核查点**：

- 题目总数与记录一致。
- 用户所有追问与复习请求都有对应记录（曾出现过一次遗漏 6 条深度追问的情况，后补写）。
- 记录命名 `interview/YYYY-MM-DD-阶段X-主题.md`（见 interview-protocol）。

校验动作几秒钟完成，但能避免「记录了 18 题却漏了 6 条追问」这类静默缺失。

## 会话存档

把完整会话另存一份到工作区，便于回溯：

```bash
mkdir -p <workspace>/sessions
# 以 Hermes 为例
hermes sessions export --session-id <id> --format jsonl <workspace>/sessions/<id>.jsonl
```

## 恢复历史会话

用户要求「恢复某个会话」时：用 harness 提供的会话检索能力读取历史，汇报进度后在当前会话从断点继续。新会话不等于原会话，但上下文已重新加载。

以 Hermes 为例：用 `session_search(session_id="<id>")` 读取完整内容（大会话截断时用 `around_message_id` 翻页）；其 `hermes sessions` 没有 `resume` 子命令（只有 list/export/delete/prune/archive/rename/browse），不要尝试。

## 注意

- 这是「求职工作区」（工作区根，默认 `~/Job/`）特有的流程，路径以 `job-workflow/references/path-conventions.md` 为准，面试规则以 `job-interview/references/interview-protocol.md` 为准。

---
name: job-interview
description: 阶段五：模拟面试。当用户说「/job-interview」「模拟面试」「开始面试」「继续面试」时触发。按 interview-protocol 进行多轮模拟面试（技术栈多桶（按配置） + 实习经历 + 项目经历），记录到 interview/。
version: 2.0.0
author: Chieko3020
license: MIT
metadata:
  hermes:
    tags: [job, career, interview, mock]
    related_skills: [job-workflow]
---

# Job Interview — 模拟面试

## Overview

阶段五：模拟面试。执行规则以 `references/interview-protocol.md` 为**唯一来源**（覆盖提问方式、隐藏 answer key、强制落盘状态机、记录规范）。按简历顺序进行多轮模拟面试：技术栈（多桶，按配置）→ 实习经历 → 项目经历，记录到 `interview/`。

路径约定请参考 `job-workflow/references/path-conventions.md`。

## When to Use

- 用户说「/job-interview」「模拟面试」「开始面试」「继续面试」
- 作为 `/job` 主调度的阶段五被调用

## 参考文件

- `references/interview-protocol.md` — 提问协议（阶段划分、题库规则、落盘纪律）
- `references/ai-prep.md` — AI 工程桶素材、薄弱点清单、追问预案
- `references/recordkeeping.md` — 记录落盘与完整性校验

## 核心流程

### 1. 加载参考文件

- `references/interview-protocol.md`（**提问协议，唯一规则来源**，必须完整遵守）
- `job-workflow/references/path-conventions.md`（路径约定）
- `references/recordkeeping.md`（记录纪律与完整性校验）

### 2. 加载上下文

- 简历：`resume/input/` 下最新 `.md`（多份时询问用户选择；不读 docx/pdf）
- 调研：`research/profile/`、`research/intern/`、`research/personal/` 下的报告
- 薄弱点：`interview/weak-areas.md`（🟡🔴 题下次优先问）
- 继续面试：读取 `interview/` 最新记录，先询问上次做到哪里，从断点继续

### 3. 技术栈阶段：生成并展示题目清单

- **7 桶全覆盖**：C++ / OS / 网络 / DB / Redis / 系统设计 / AI 工程
- 每桶 3-4 题，单场清单 **21-28 题**，**面试开始前生成并展示给用户**
- 每次面试清单可不同（各桶题库随机/轮换）
- **禁止**手撕题/API 默写；用"口头解释原理"题（线程池怎么写、无锁队列等）

### 4. 逐题循环（强制状态机，顺序不可变）

```
提问 → 用户回答 → 评价反馈（✅优点+❌不足）→ 完整参考答案 → 落盘（write_file 失败不推进）→ 询问是否继续 → 下一题
```

- 实习/项目经历：简历锚点提问（"简历写了 xxx，讲讲具体实现/流程"），追问 2-3 层（实现细节 → 设计权衡/边界 → 踩坑/线上问题）
- 代码只作 answer key：存疑/答不上时翻代码给准确参考答案；叙述与代码矛盾时当场追问；提问永不引用 file:line
- 落盘：每题反馈完**立即** write_file（四段式 + verdict + 弱点标签），以返回 success 为准

### 5. 面试后收尾

- 更新 `interview/weak-areas.md`（🟡🔴 题入弱点索引，下次优先问）
- 导出会话（如 Hermes 的 `hermes sessions export`），对照核查所有题目、追问、复习是否全部落盘

## 面试顺序约定

| 阶段 | 内容 | 题数 | 说明 |
|------|------|------|------|
| 技术栈 | 7 桶：C++/OS/网络/DB/Redis/系统设计/AI 工程 | 21-28（每桶 3-4） | 开始前展示清单；口头原理解释，无手撕 |
| 实习经历 | Android Framework 音频上行 | ≥20 | 简历锚点 + 追问 2-3 层 |
| 项目经历 | 项目 A / 项目 B 等 | ≥20 | 简历锚点 + 追问 2-3 层 |

## 已知薄弱点

静态种子已迁入 `interview/weak-areas.md`（首次面试时初始化），面试中动态累积，下次优先问。历史种子（来自之前面试记录）：

- std::move 方向（左→右转右值引用）
- condition_variable::wait 逻辑（先释放锁→阻塞→唤醒后获取锁）
- 假唤醒 vs 惊群区别
- WebSocket Upgrade 握手流程
- HTTP 长连接边界界定（Content-Length / chunked / 连接关闭）
- 内存对齐方向（空间换时间）
- MySQL IS NULL 索引
- SDS 结构细节
- 惊群效应几种场景

## Common Pitfalls

1. **落盘不真实**：禁止口称"已保存"——以 write_file 返回 success 为准，失败重试，不推进下一题。
2. **手撕题混入**：禁止"写出 xxx 代码"类题，技术栈一律口头原理解释。
3. **背代码**：禁止要求口述逐行代码，只要求讲清流程/实现。
4. **追问过深**：每题追问上限 2-3 层，超过转参考答案。
5. **结合代码提问**：代码只作 answer key，不作问题来源；提问永不引用 file:line。
6. **记录攒到最后**：每题反馈完立即落盘，禁止攒到面试结束。
7. **从模块中间开始**：继续上次面试时，先询问上次做到哪里，从断点继续。

## Verification Checklist

- [ ] 面试开始前展示技术栈题目清单（21-28 题，7 桶全覆盖）
- [ ] `interview/` 下命名符合 `YYYY-MM-DD-阶段X-主题.md`
- [ ] 每道题包含题目、回答、反馈、参考答案四部分 + verdict + 弱点标签
- [ ] 追问和复习内容同样记录
- [ ] 落盘失败未推进下一题
- [ ] 面试后使用会话导出核验完整性
- [ ] weak-areas.md 已刷新

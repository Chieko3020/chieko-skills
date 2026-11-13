---
name: job-project
description: 阶段三：个人项目调研。当用户说「/job-project」「调研项目」「项目经验调研」时触发。读取 projects/personal/ 下的个人项目源码，输出调研报告到 research/personal/。
version: 1.0.0
author: Chieko3020
license: MIT
metadata:
  hermes:
    tags: [job, career, project, research]
    related_skills: [job-workflow]
---

# Job Project — 个人项目调研

## Overview

阶段三：个人项目经验调研。读取 `projects/personal/` 下的个人项目源码，按 `references/project-deep-investigation-template.md` 生成深度调研报告到 `research/personal/`。

路径约定请参考 `job-workflow/references/path-conventions.md`。

## When to Use

- 用户说「/job-project」「调研项目」「项目经验调研」
- 作为 `/job` 主调度的阶段三被调用

## 核心流程

### 1. 加载参考文件

加载 `job-workflow/references/path-conventions.md` 获取路径约定。

### 2. 读取个人项目

- 遍历 `projects/personal/` 下的每个项目目录
- 读取项目源码，可以委派子 agent 并行分析

### 3. 生成项目调研报告

对每个个人项目，按 `references/project-deep-investigation-template.md` 生成深度调研报告，包含：

- **架构设计**：模块划分、核心链路
- **核心亮点**（3-5 个，含代码细节）
- **性能数据**：实测指标
- **可优化点**：诚实评估
- **面试讲稿**：3 分钟口述版
- **常见追问预案**：面试官可能追问的方向

### 4. 输出验证

确认 `research/personal/` 下每个项目都有对应的 `.md` 文件。

### 5. 录入新项目（可选）

用户提供项目素材（文档、说明、聊天记录）时，先按 `research/personal/<项目名>.md` 的结构提炼，向用户展示确认后落盘，再走第 3 步生成调研报告。素材越具体，后续调研质量越高。

## 特殊说明

- 项目应有互补定位，避免重叠叙事（例如一个偏应用层创新，一个偏基础层能力）
- 两个核心项目优先分析，其余项目可选

## Common Pitfalls

1. **不读源码只写 README 摘要**：必须深入阅读 `src/`、`include/`、`CMakeLists.txt`、测试文件。
2. **性能数据编造**：所有性能数据必须来自真实测量，标注测试环境。
3. **项目定位重叠**：两个核心项目必须有差异化定位。

## Verification Checklist

- [ ] `research/personal/` 下每个核心项目都有对应的 `.md` 文件
- [ ] 报告包含架构、核心亮点、性能数据、可优化点、面试讲稿
- [ ] 性能数据来自真实测量，标注测试环境
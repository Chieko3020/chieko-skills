---
name: job-intern
description: 阶段二：实习项目调研。当用户说「/job-intern」「调研实习」「实习经历调研」时触发。读取 projects/intern/ 下的实习项目源码，输出调研报告到 research/intern/。
version: 1.0.0
author: Chieko3020
license: MIT
metadata:
  hermes:
    tags: [job, career, intern, research]
    related_skills: [job-workflow]
---

# Job Intern — 实习项目调研

## Overview

阶段二：实习经历调研。读取 `projects/intern/` 下的实习项目源码，按 `references/refine.md` 的模板生成调研报告到 `research/intern/`。

路径约定请参考 `job-workflow/references/path-conventions.md`。

## When to Use

- 用户说「/job-intern」「调研实习」「实习经历调研」
- 作为 `/job` 主调度的阶段二被调用

## 核心流程

### 1. 加载参考文件

加载 `job-workflow/references/path-conventions.md` 获取路径约定。

### 2. 读取实习项目

- 遍历 `projects/intern/` 下的每个项目目录
- 读取项目源码（非 README 表面阅读），可以委派子 agent

### 3. 生成实习调研报告

对每个实习项目，按 `references/refine.md` 生成《实习提炼报告》，包含：

1. **核心定位** — 这段实习本质属于什么
2. **简历版** — 直接可写进简历的描述
3. **面试口述版** — 面试时怎么讲（3 分钟口述）
4. **STAR 亮点** — 最值得讲的一件事（S/T/A/R 四段）
5. **核心亮点提炼** — 这段经历值钱在哪
6. **岗位适配建议** — 不同岗位怎么写
7. **诚实警告** — 哪些不能硬讲

然后按 `job-project/references/project-deep-investigation-template.md` 对每个项目生成深度调研报告，包含架构、技术难点、修复记录等。

### 4. 输出验证

确认 `research/intern/` 下每个项目都有对应的 `.md` 文件。

## 特殊说明

- 实习为团队开发，调研时需区分「本人贡献」和「团队贡献」
- 诚实警告部分必须写清楚，面试时不能吹过头

## Common Pitfalls

1. **把团队贡献说成自己的**：调研时必须区分，诚实警告部分要明确标注。
2. **不读代码直接写报告**：必须阅读源码，尤其关注补丁/commit 记录。

## Verification Checklist

- [ ] `research/intern/` 下每个实习项目都有对应的 `.md` 文件
- [ ] 报告包含 7 个模块（核心定位→简历版→口述版→STAR→亮点→适配→警告）
- [ ] 本人贡献和团队贡献已明确区分
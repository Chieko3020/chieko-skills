---
name: job-profile
description: 阶段一：生成个人档案。当用户说「/job-profile」「生成个人档案」「更新个人档案」时触发。读取简历和项目代码，输出 self_profile.md 和 resume_base.md 到 research/profile/。
version: 1.0.0
author: Chieko3020
license: MIT
metadata:
  hermes:
    tags: [job, career, profile, research]
    related_skills: [job-workflow]
---

# Job Profile — 个人档案生成

## Overview

阶段一：生成个人档案。读取 `resume/input/` 下的旧简历（如有）和项目的源码，输出个人档案到 `research/profile/`。

路径约定请参考 `job-workflow/references/path-conventions.md`。

## When to Use

- 用户说「/job-profile」「生成个人档案」「更新个人档案」
- 作为 `/job` 主调度的阶段一被调用

## 核心流程

### 1. 加载参考文件

加载 `job-workflow/references/path-conventions.md` 获取路径约定。

### 2. 读取已有材料

- 检查 `resume/input/` 下是否有旧简历，如果有则读取
- 检查 `projects/personal/` 和 `projects/intern/` 下是否有项目源码

### 3. 生成个人档案

基于本地简历与项目代码生成：

- **`research/profile/self_profile.md`**：基本信息、技术栈（按熟练度分级）、核心能力、求职偏好、项目/实习概览
- **`research/profile/resume_base.md`**：全量基础简历（无页数限制，含所有项目完整描述，供后续按 JD 裁剪）

### 4. 输出验证

确认两个文件都已写入、内容非空。

## 特殊说明

- 如果已有旧档案，询问用户是覆盖更新还是增量补充
- 技术栈必须按熟练度分级（如 ★★★★★）
- 项目描述用 STAR 法则，四段式结构（破题句→架构→核心功能→量化结果）

## Common Pitfalls

1. **不读源码直接写 profile**：必须阅读项目源码，不能只读 README 表面描述。
2. **技术栈表述不准确**：AI 术语必须精确（如贪心最长子串匹配 ≠ BPE）。

## Verification Checklist

- [ ] `research/profile/self_profile.md` 存在且非空
- [ ] `research/profile/resume_base.md` 存在且非空
- [ ] 内容包含基本信息、技术栈、核心能力、项目概览
- [ ] 技术栈按熟练度分级
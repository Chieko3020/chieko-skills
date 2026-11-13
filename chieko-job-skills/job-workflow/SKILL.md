---
name: job-workflow
description: 求职工作流主调度入口。当用户说「/job」「求职工作流」「开始求职流程」时触发。检查各阶段完成状态，引导用户按顺序执行或跳转到指定阶段。
version: 1.0.0
author: Chieko3020
license: MIT
metadata:
  hermes:
    tags: [job, workflow, career, orchestration]
    related_skills: [job-profile, job-intern, job-project, job-resume, job-interview]
---

# Job Workflow — 求职工作流主调度

## Overview

求职工作流的主调度入口。管理 5 个阶段的完整生命周期：个人档案 → 实习调研 → 项目调研 → 简历生成 → 模拟面试。每个阶段由一个独立的 `/job-*` skill 实现。

所有工作路径约定在 `references/path-conventions.md`，状态检查逻辑在 `references/state-check.md`；工作区结构与产物约定见 `references/workspace.md`，git 约定见 `references/git-workflow.md`。

## 初始化检测（每次启动先做）

检查两处：

- `rule/job-config.md` — 个人配置（方向、题库、简历偏好）
- `research/profile/self_profile.md` — 个人档案

任一缺失时**不要直接进入阶段调度**，先输出：

> 工作区还没初始化。先跑 `/job-setup`：它会带你配置求职方向、导入项目与实习素材（周报/培养记录/旧简历/代码仓库都行），再生成个人档案。

用户坚持跳过时，按默认值继续，但在状态面板里标注「未初始化，配置与素材缺失」。

两者都存在 → 正常进入状态面板。

## When to Use

- 用户说「/job」「开始求职流程」「求职工作流」时触发
- 用户说「看看我求职进度」「求职状态」时触发（仅输出状态面板，不执行）
- 用户说「/job-profile」等直接跳转子阶段时，由对应子 skill 处理，本 skill 不介入

## 核心流程

### 1. 加载参考文件

加载 `references/path-conventions.md` 和 `references/state-check.md` 获取路径约定和状态检查逻辑。

### 2. 检查当前状态

按 `state-check.md` 的规则检查各阶段完成状态，输出状态面板。

### 3. 引导用户选择

根据状态面板，提示用户：

- 如果所有阶段已完成 → 询问是否重新执行某阶段
- 如果有未完成阶段 → 引导用户按顺序从第一个未完成阶段开始
- 如果用户想跳到特定阶段 → 直接跳转（独立触发兼容）

### 4. 执行阶段

按用户选择，调用对应的子 skill：

| 阶段 | skill | 说明 |
|------|-------|------|
| 阶段一 | `job-profile` | 生成个人档案（self_profile.md + resume_base.md） |
| 阶段二 | `job-intern` | 调研实习项目 |
| 阶段三 | `job-project` | 调研个人项目 |
| 阶段四 | `job-resume` | 生成/优化简历 |
| 阶段五 | `job-interview` | 模拟面试 |

## 各 skill 的依赖关系

| Skill | 依赖 | 说明 |
|-------|------|------|
| job-setup | 无 | 阶段 0：初始化工作区（配置 + 素材导入），缺失时先跑它 |
| job-profile | 无 | 所有阶段的基础 |
| job-intern | 无 | 可独立触发 |
| job-project | 无 | 可独立触发 |
| job-resume | 建议先完成 profile+intern+project | 依赖已有调研报告 |
| job-interview | 建议先有简历 | 依赖已有简历和调研 |

## 独立触发说明

每个 `/job-*` skill 都支持独立触发，不强制要求先走主调度。但 resume 和 interview 阶段的输出质量依赖于先前阶段的调研结果。

## Common Pitfalls

1. **跳过调研直接生成简历**：简历质量会下降。建议先完成 profile/intern/project 调研再生成简历。
2. **面试不问项目细节**：模拟面试阶段按 `job-interview/references/interview-protocol.md` 执行，按简历顺序深入提问。
3. **面试记录不落盘**：每答完一题必须立即 write_file 落盘，不能攒到最后一起写。
4. **路径误用**：所有路径以 `references/path-conventions.md` 为准，不要硬编码路径。

## Verification Checklist

- [ ] 状态面板正确反映各阶段完成情况
- [ ] 用户选择后跳转到正确的子 skill
- [ ] 独立触发和串行触发都工作正常
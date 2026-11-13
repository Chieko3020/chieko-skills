---
name: job-resume
description: 阶段四：简历生成与优化。当用户说「/job-resume」「生成简历」「优化简历」「定制简历」时触发。基于调研报告和旧简历，输出优化后的简历到 resume/output/。
version: 1.0.0
author: Chieko3020
license: MIT
metadata:
  hermes:
    tags: [job, career, resume, cv]
    related_skills: [job-workflow, grill-me]
---

# Job Resume — 简历生成与优化

## Overview

阶段四：简历生成与优化。基于前三个阶段（profile/intern/project）的调研报告和 `resume/input/` 下的旧简历，生成或优化简历输出到 `resume/output/`。

路径约定请参考 `job-workflow/references/path-conventions.md`。

## When to Use

- 用户说「/job-resume」「生成简历」「优化简历」「定制简历」
- 作为 `/job` 主调度的阶段四被调用

## 核心流程

### 1. 加载参考文件

加载 `job-workflow/references/path-conventions.md` 获取路径约定。

### 2. 选择旧简历（如有）

如果 `resume/input/` 下有多份旧简历，列出所有文件让用户选择：

- 列出文件名和简要描述
- 让用户选择使用哪份作为基础
- 也可以选择「从零生成」

### 3. 使用 grill-me 确认需求

在生成简历前，必须用 grill-me 确认：

- 目标岗位方向（见 `rule/job-config.md` 的「方向」节；未配置时先问用户）
- 项目选择和顺序
- 是否要针对特定 JD 做定向优化
- 定位偏好（如强调 C++ 能力还是架构设计）

### 4. 生成简历

按 `references/writing-rules.md` 的规范，结合前三阶段调研报告生成简历：

- 三大板块：技术栈、实习经历、项目经历
- 语言与篇幅按配置（默认中文、一页 A4），STAR 法则
- 四段式项目描述（破题句→架构→核心功能→量化结果）
- 先输出 markdown 预览

### 5. 用户确认

- 先输出 .md 预览给用户审阅
- 用户确认后再生成最终版本
- 如果用户需要 .docx 格式，使用 docx skill 转换

## 简历写作规范

完整规范见 `references/writing-rules.md`：

- 技术名词必须有因果关联（每个技术点交代解决了什么问题）
- 问题导向叙事，不堆术语
- 量化数据须诚实、可追溯
- 不将标准做法包装为优化点
- 项目定位必须互斥

## 配套面试材料（讲稿）

简历定稿后，可为每个项目生成口述讲稿，做法见 `references/pitch-script.md`：

- 5 段结构：开场句 → 背景与问题 → 我做了什么 → 结果 → 与本岗位的连接
- 90-120 秒（中文 200-280 字 / 英文 180-250 词），每篇附 2-3 条可能追问
- 语言约定：默认中文；用户说「English version」切英文并保持，双语时中英各一页

写作示例见 `references/resume-star-format.md`，加分项目设计见 `references/project-design.md`。

## Common Pitfalls

1. **跳过 grill-me 直接生成**：必须先用 grill-me 确认需求，否则可能不符合用户期望。
2. **技术术语不准确**：如「贪心最长子串匹配」说成「BPE」。
3. **不先预览 .md 直接输出最终版**：必须先给用户审阅 markdown 版本。

## Verification Checklist

- [ ] `resume/output/` 下有简历文件
- [ ] 简历符合一页 A4、STAR 法则
- [ ] 技术栈、实习经历、项目经历三大板块齐全
- [ ] 用户已确认过内容
- [ ] 已跑 `scripts/verify_resume.sh <简历.md>`（em dash/箭头、Joplin 残留、联系方式重复）
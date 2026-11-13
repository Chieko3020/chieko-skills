---
name: job-setup
description: 阶段 0：初始化求职工作区。当用户说「/job-setup」「初始化求职」「第一次用 job」「导入我的项目/简历/实习材料」时触发。引导完成个人配置、原始素材导入、档案与调研生成，让后续 /job 的五个阶段有料可用。
version: 1.0.0
author: Chieko3020
license: MIT
metadata:
  hermes:
    tags: [job, career, onboarding, setup]
    related_skills: [job-workflow, job-profile, job-intern, job-project]
---

# Job Setup — 求职工作区初始化

## Overview

求职链路的前置准备，不是求职阶段本身。`job-workflow` 检测到工作区未初始化时会引导到这里。

它解决三件事：**偏好配置**（个人参数落盘）、**素材导入**（用户手里的原始材料归位）、**素材生成**（把原料变成档案与调研）。

## When to Use

- 首次使用求职技能包
- `job-workflow` 提示「工作区未初始化」
- 用户说「导入我的项目 / 简历 / 实习材料」
- 用户只补某一步（如只改配置、只加博客素材）

## 路径约定

所有路径相对于工作区根（默认 `~/Job/`），见 `job-workflow/references/path-conventions.md`。配置项与默认值见 `job-workflow/references/configuration.md`。

## 四步流程

### 第 1 步：环境检查

```bash
ls <workspace-root>/ 2>/dev/null || mkdir -p <workspace-root>
```

检查并列出已有内容：`raw/`、`rule/`、`research/`、`resume/`、`interview/`、`projects/`。缺失的目录按 `path-conventions.md` 建立骨架（含 `raw/{intern,projects,blog,jd}/`）。

**幂等**：已有目录不重建；已有文件不覆盖。

### 第 2 步：偏好配置

交互式收集，每问给默认值，用户回车即用：

1. 主投方向、次投方向、排除方向
2. 技术栈桶（可基于方向推荐默认 7 桶：语言 / OS / 网络 / DB / 缓存 / 系统设计 / AI 工程）
3. 每桶题量、单场题量、追问层数
4. 简历语言、篇幅、板块
5. 面试顺序

写入 `rule/job-config.md`（模板见 `configuration.md`）。**已存在时先展示当前值，只问要改的项**，不整份重写。

### 第 3 步：素材导入

先给用户一张对照表，让他对号入座——多数人不知道自己手里的东西该放哪：

| 你手里的材料 | 放到 | 之后谁用 |
|---|---|---|
| 旧简历（docx / pdf / md） | `resume/input/` | `job-profile` |
| 项目代码仓库 | `projects/personal/<项目>/` | `job-project` |
| 实习代码 / 补丁 | `projects/intern/<项目>/` | `job-intern` |
| 培养记录、工作汇报、周报 | `raw/intern/<项目>/` | `job-intern` |
| 项目设计文档 / 聊天记录 / 复盘 | `raw/projects/<项目>/` | `job-project` |
| 技术博客 / 学习笔记 | `raw/blog/` | `job-interview`（AI 工程桶素材） |
| 目标岗位 JD | `raw/jd/` | `job-resume` |

支持三种导入方式，按用户方便来：

- **粘贴文本**：直接写进对应目录的文件
- **本地文件/目录**：给出路径，复制到对应位置（保留原文件）
- **git 仓库**：clone 到 `projects/personal/` 或 `projects/intern/`

**只搬不改**：`raw/` 里的材料保持原样，提炼交给后面的阶段技能。导入后列出清单让用户确认。

### 第 4 步：生成档案（触发已有的阶段技能）

本技能不重复实现生成逻辑，只负责按依赖顺序触发并检查产物：

```
raw/intern/* + projects/intern/*    → /job-intern  → research/intern/*.md
projects/personal/*                 → /job-project → research/personal/*.md
上述产物 + resume/input/*           → /job-profile → research/profile/{self_profile,resume_base}.md
```

缺材料时不要硬跑：告诉用户缺哪类，建议补什么（如「没有实习材料，`job-intern` 可跳过」）。

### 第 5 步：体检报告

输出初始化结果：

- 已有素材：按 `raw/` 各子目录计数
- 已生成产物：档案、调研报告清单
- 缺失项：哪些阶段的材料没有，影响什么
- 下一步：`/job` 或直接 `/job-resume`（材料已够时）

## 幂等与重跑

- 每一步都先检测再执行：配置存在 → 展示后询问；目录存在 → 列出已有；产物存在 → 跳过并说明
- 支持单步重入：用户说「只改配置」「只加博客素材」时，跳过其它步骤
- `--reset` 只重建 `rule/job-config.md`，不动素材与产物

## Common Pitfalls

1. **一上来抛问卷**：应先扫描已有工作区，能复用的不重复问。
2. **替用户编造素材**：`raw/` 只接收用户提供的内容；没有就说没有。
3. **把素材塞进技能目录**：所有个人材料只进工作区，技能目录只放规则。
4. **跳过体检直接宣布完成**：没有产物的初始化等于没做。

## Verification Checklist

- [ ] `rule/job-config.md` 存在且方向已填
- [ ] `raw/` 四个子目录已建
- [ ] 至少一类素材已导入（旧简历 / 项目代码 / 实习材料 之一）
- [ ] `research/profile/self_profile.md` 与 `resume_base.md` 存在
- [ ] 体检报告列出缺失项与下一步

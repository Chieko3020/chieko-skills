# Job Workspace 路径约定

所有路径相对于**工作区根**，默认 `~/Job/`。换目录只需改这一处（以及下文结构图），技能内其余路径都按相对路径处理。

## 分层

| 层 | 位置 | 内容 |
|---|---|---|
| 原始素材 | `raw/` | 用户提供的原料：周报、培养记录、聊天记录、旧文档、JD |
| 结构化产物 | `research/`、`resume/`、`interview/` | 技能生成的档案、调研、简历、面试记录 |
| 项目源码 | `projects/` | 代码仓库（git submodule 或 symlink，不纳入工作区 git） |
| 个人配置 | `rule/job-config.md` | 求职方向、题库范围、简历偏好等可调参数 |

## 目录结构

```
<workspace-root>/              # 默认 ~/Job/
├── raw/                       # 原始素材（用户提供，技能只读）
│   ├── intern/                #   实习相关：培养记录、工作汇报、周报
│   ├── projects/              #   项目相关：设计文档、聊天记录、复盘
│   ├── blog/                  #   技术博客/笔记（AI 工程桶的 answer key）
│   └── jd/                    #   目标岗位 JD
├── rule/
│   └── job-config.md          # 个人配置（方向、题库、简历偏好）
├── projects/
│   ├── intern/                # 实习项目源码/补丁
│   ├── personal/              # 个人项目源码
│   └── aosp/                  # 平台源码镜像（可选，如 AOSP 树）
├── research/
│   ├── profile/               # 个人档案
│   │   ├── self_profile.md    #   技能标签、求职偏好
│   │   ├── resume_base.md     #   全量基础简历
│   │   ├── user-projects.md   #   项目素材库（阶段三产物）
│   │   └── ai-*.md            #   AI/LLM 复习材料（按需）
│   ├── intern/                # 实习调研报告
│   ├── personal/              # 个人项目调研报告
│   └── reference/             # 技术参考笔记（面试陷阱等个人整理，不是规则）
├── resume/
│   ├── input/                 # 原始简历（用户提供的旧简历）
│   └── output/                # 生成/优化后的简历（markdown 直接放这里）
├── interview/                 # 模拟面试记录
│   ├── YYYY-MM-DD-阶段X-主题.md
│   └── weak-areas.md          # 薄弱点索引
├── PRD/                       # 需求文档
├── sessions/                  # 会话导出存档
└── temp/                      # 临时/归档
```

## 关键路径速查

| 用途 | 路径 |
|---|---|
| 个人配置 | `rule/job-config.md` |
| 原始素材 | `raw/{intern,projects,blog,jd}/` |
| 个人档案输出 | `research/profile/self_profile.md`、`research/profile/resume_base.md` |
| 项目素材库 | `research/profile/user-projects.md` |
| 实习调研输出 | `research/intern/<project-name>.md` |
| 项目调研输出 | `research/personal/<project-name>.md` |
| 旧简历输入 | `resume/input/`（可能有多份，让用户选择） |
| 技术参考笔记 | `research/reference/` |
| 新简历输出 | `resume/output/` |
| 面试记录 | `interview/YYYY-MM-DD-阶段X-主题.md` |
| 薄弱点索引 | `interview/weak-areas.md` |

## 项目调研须知

- 调研项目时需要**阅读项目代码**（非 README 表面阅读），可以委派子 agent
- 项目位于 `projects/intern/` 和 `projects/personal/`，但**不纳入工作区根的 git 版本控制**（它们是 git submodule 或 symlink）
- 原始素材（`raw/`）只读不改：技能从中提炼，产物写入 `research/`，原始材料保持原样

## 个人数据边界

本文件描述的工作区**不属于技能目录**。技能目录只放规则与模板，个人素材、配置、产物全部在工作区，二者不混放。

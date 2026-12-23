# chieko-skills

一组按工作流组织的 Agent Skills：求职全流程、规划-实现-审查流水线、中文写作风格、会话交接。按包名分目录，安装到任意支持 Agent Skills 的工具（DSH、Claude Code、Codex、Hermes 等）。

- **求职工坊**：从个人档案、项目调研、简历定制到模拟面试的完整链路，产物落盘可追溯。
- **DW 流水线**：`dw-plan` 冻结 SPEC → `dw-execute` 隔离子会话实现 → `dw-review` 独立审查 → `dw-ship` 交付与收尾。
- **写作与交接**：中文博客风格约束、去 AI 腔、跨 agent 会话交接。
- **通用工具**：代码解释（`how` / `why`）、并行候选与影响面验证（`arena` / `blast-radius`）、性能验收（`benchmark-checklist`）、TypeScript 规范、前端设计与现代 Web 指南、向上汇报（`wangchu-reporting`）。
- **零外部求职引擎**：求职链路的提炼、调研、讲稿、面试协议全部内置，只依赖 9 个上游技能里的写作与规划类工具。

## 安装

```bash
git clone https://git.chieko3020.xyz/Chieko3020/chieko-skills.git
cd chieko-skills
./install.sh                      # 默认装到 ~/.agents/skills
./install.sh /path/to/skills      # 或指定目标目录
```

`install.sh` 做两件事：把 4 个自有包原样放进技能根；把 `third_party/` 下的每个技能扁平展开到技能根（多数 harness 只扫描一层目录，展开后 `/grill-me`、`/tdd` 这类斜杠命令才可用）。

安装后重启或刷新 agent 会话，技能即被发现。目标目录里的同名技能会被覆盖（可重复执行）。

## 首次使用

装完先跑：

```
/job-setup
```

它带你完成三件事：配置求职方向与题库范围（写入工作区 `rule/job-config.md`）、导入原始素材（旧简历、项目代码、实习周报/培养记录）、生成个人档案与调研报告。没初始化就直接跑 `/job` 时，主调度会提示你回到这一步。

## 三层结构

| 层 | 位置 | 内容 | 进本仓库 |
|---|---|---|---|
| 规则 | `~/.agents/skills/`（本仓库） | 流程、协议、模板、默认值 | 是 |
| 配置 | `<workspace>/rule/job-config.md` | 求职方向、题库范围、简历偏好 | 否 |
| 数据 | `<workspace>/{raw,research,resume,interview}/` | 原始素材与生成产物 | 否 |

技能只提供默认值，`rule/job-config.md` 存在时以它为准；原始素材放 `raw/`，成品放 `research/`；技能目录里不含任何个人事实，可以整目录公开与升级。

## 技能总览

### chieko-job-skills（7）

求职链路按阶段拆分，每个阶段可独立触发。

| 技能 | 触发 | 作用 |
|---|---|---|
| `job-setup` | `/job-setup` | 阶段 0：初始化工作区——偏好配置、素材导入、档案生成 |
| `job-workflow` | `/job` | 主调度：检查各阶段完成状态，引导跳转 |
| `job-profile` | `/job-profile` | 阶段一：读旧简历与项目源码，产出个人档案 |
| `job-project` | `/job-project` | 阶段三：个人项目深度调研 |
| `job-intern` | `/job-intern` | 阶段二：实习经历调研 |
| `job-resume` | `/job-resume` | 阶段四：按 JD 生成定制简历 + 项目讲稿 |
| `job-interview` | `/job-interview` | 阶段五：模拟面试，记录薄弱点 |

### chieko-workflow-skill（4）

规划、实现、审查三段式。参考 [matt-skills-with-to-goal](https://github.com/tt-a1i/matt-skills-with-to-goal) 的合同模型，把「讨论」和「实现」放进不同会话。

| 技能 | 作用 |
|---|---|
| `dw-plan` | 质询需求 → 冻结 `SPEC.md`（内含 `SPEC READY` 块） |
| `dw-execute` | 按 SPEC 开子会话执行，产出 EXECUTION RECEIPT |
| `dw-review` | 对变更做 Standards / Spec 双轴并行审查 |
| `dw-ship` | 交付阶段：按授权 push / 开 PR / 等检查与批准 / 合并 / 合并后验证与收尾 |

四个阶段的默认产物布局见 `chieko-workflow-skill/DEFAULT-LAYOUT.md`；项目已有文档约定时优先遵循。

### chieko-writing-skill（1）

| 技能 | 作用 |
|---|---|
| `blog-writing-style-chieko` | 中文技术博客风格约束：严肃中性、表格与 bullet 组织、禁 emoji 与口语化连接词 |

### chieko-handoff-skill（1）

| 技能 | 作用 |
|---|---|
| `chieko-handoff` | 把当前会话压成结构化交接文档，供另一个 agent 接手 |

## 第三方技能

随仓库分发（`third_party/`），安装后同样可用。来源与许可见 [NOTICE.md](NOTICE.md)。

| 目录 | 技能 | 来源 |
|---|---|---|
| `matt-skills-with-to-goal/` | `grill-me`、`grilling`、`grill-with-docs`、`domain-modeling`、`to-spec`、`to-tickets`、`spec-executor`、`code-review`、`tdd`、`codebase-design`、`roundtable` | [tt-a1i/matt-skills-with-to-goal](https://github.com/tt-a1i/matt-skills-with-to-goal)（MIT，fork 自 [mattpocock/skills](https://github.com/mattpocock/skills)） |
| `humanizer-zh/` | `humanizer-zh` | [op7418/humanizer-zh](https://github.com/op7418/humanizer-zh)（MIT） |
| `humanizer-zh-next/` | `humanizer-zh-next` | [Hyacehila/humanizer-zh-next](https://github.com/Hyacehila/humanizer-zh-next)（MIT） |
| `pstack/` | `how`、`why`、`unslop`、`poteto-teach`、`blast-radius`、`arena`、`benchmark-checklist`、`bro`、`in-your-own-words`、`typescript-best-practices` | [cursor/plugins](https://github.com/cursor/plugins) 的 pstack（MIT） |
| `demolab/` | `gemini-frontend-design` | [google-gemini/demolab](https://github.com/google-gemini/demolab)（Apache-2.0） |
| `modern-web-guidance/` | `modern-web-guidance`（含本地 `guides/` 离线语料） | [GoogleChrome/modern-web-guidance](https://github.com/GoogleChrome/modern-web-guidance)（Apache-2.0） |
| `wangchu-reporting/` | `wangchu-reporting`（技能本体在 `skill/`） | [Terencesun/wangchu-reporting](https://github.com/Terencesun/wangchu-reporting)（MIT） |

### 依赖关系

`dw-plan` 依赖 `grill-me` / `grill-with-docs` / `to-spec` / `to-tickets`；`dw-execute` 依赖 `spec-executor` / `to-tickets`；`dw-review` 依赖 `code-review`；`chieko-handoff` 与 `job-resume` 依赖 `grill-me`。这些都在 `third_party/` 里，装完即满足。

新增的 pstack 技能中，`poteto-teach` 依赖 `how` / `why` / `unslop`，`blast-radius` 依赖 `how` / `why` / `arena` / `unslop`。pstack 技能保留上游的显式调用/模型可调用分类与 `agents/openai.yaml`。

求职链路的提炼与讲稿已内联各阶段技能（`job-intern/references/refine.md`、`job-resume/references/pitch-script.md`），不再依赖外部引擎。

`interview-skills`（大厂模拟面试官）是求职链路里的**可选执行引擎**：上游没有 LICENSE 文件，按默认版权保留处理，本仓库不含其内容。需要时从 [jennifer88huang/interview-skills](https://github.com/jennifer88huang/interview-skills) 自行安装；没有它，`job-interview` 仍可独立完成模拟面试。

## 目录结构

```
chieko-skills/
├── chieko-job-skills/          # 7 个求职技能
│   ├── job-workflow/references/            # 路径约定、阶段检查、工作区
│   ├── job-interview/references/           # 面试协议、记录纪律、AI 准备
│   ├── job-project/references/             # 调研模板与分析模式
│   └── job-resume/references/              # 写作规范、讲稿、示例
├── chieko-workflow-skill/      # dw-plan / dw-execute / dw-review / dw-ship + DEFAULT-LAYOUT.md
├── chieko-writing-skill/       # blog-writing-style-chieko
├── chieko-handoff-skill/       # chieko-handoff
├── third_party/                # 上游技能与各自 LICENSE
├── install.sh
└── NOTICE.md
```

## 个人数据放在哪

求职链路会读取工作区里的个人文件，**这些文件不进仓库**：

| 文件 | 位置（工作区根默认 `~/Job/`） | 模板 |
|---|---|---|
| 项目与实习素材 | `research/profile/user-projects.md` | `chieko-job-skills/job-workflow/references/templates/user-projects.example.md` |
| 简历 | `resume/output/markdown/<版本>.md` | `chieko-job-skills/job-workflow/references/templates/resume.example.md` |
| 实习深度调研 | `research/intern/<项目>.md` | `chieko-job-skills/job-workflow/references/templates/intern-deep-dive.example.md` |
| 个人配置 | `rule/job-config.md` | `chieko-job-skills/job-workflow/references/configuration.md` |
| 原始素材 | `raw/{intern,projects,blog,jd}/` | —（用户自备） |

工作区结构见 `chieko-job-skills/job-workflow/references/path-conventions.md`。换工作区目录只需改那里的根路径。

## 许可

自有技能：MIT（见 [LICENSE](LICENSE)）。第三方技能保留各自许可，见 [NOTICE.md](NOTICE.md)。

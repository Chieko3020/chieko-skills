# examples

本地文件的**模板骨架**。技能运行时会读取你在本地工作区生成的真实文件，这些模板不参与执行。

| 模板 | 复制到（默认工作区） | 用途 |
|---|---|---|
| `user-projects.example.md` | `research/profile/user-projects.md` | 项目与实习的核心素材库 |
| `resume.example.md` | `resume/output/markdown/<版本>.md` | 简历结构骨架 |
| `intern-deep-dive.example.md` | `research/intern/<项目>.md` | 实习项目深度调研 |

约定：

- 真实文件属于**用户数据**，只放在本地工作区，不进这个仓库。
- 工作区根目录默认 `~/Job`，可用技能里的路径约定改写；见 `job-workflow/references/path-conventions.md`。
- 仓库里的技能只读这些文件，不内置任何人的真实经历。

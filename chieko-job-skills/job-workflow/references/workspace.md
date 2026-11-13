## Job Workspace Management

### 目标目录结构

```
<workspace-root>/    # 默认 ~/Job/
├── project/          # 项目仓库
│   ├── personal/     #   个人项目
│   ├── intern/       #   实习项目
│   └── research/     #   调研/分析类项目
├── resume/
│   ├── input/{docx,pdf,markdown}/
│   └── output/{docx,pdf,markdown}/
├── research/
│   ├── intern/       # 实习相关调研
│   ├── project/      # 项目调研
│   └── profile/      # 个人履历
├── interview/        # 模拟面试历史
├── rule/             # 合并后的 AGENTS.md
└── temp/             # 归档
```

### 简历优化（input 旧简历 → output 优化版）

- 规则文档: `job-interview/references/interview-protocol.md`（模拟面试唯一规则来源）
- grill-me 决策清单：求职定位方向、实习公司名是否脱敏、技能板块写法、输出位置与项目顺序
- 笔记工具导出残留清理：删除表格包裹标记（如 Joplin 的 `joplin-table-wrapper`）、空表格行、重复联系方式行、反斜杠转义残留
- 校验: 运行 `job-resume/scripts/verify_resume.sh <简历.md>`

### 模拟面试约定

- 完整规则见 `job-interview/references/interview-protocol.md`（唯一来源），此处仅摘要：
- 顺序与题量以 `rule/job-config.md` 为准（默认：技术栈 → 实习经历 → 项目经历）
- 无手撕题/API 默写；实习/项目用简历锚点 + 追问 2-3 层；代码只作 answer key
- 每题即时反馈 + 完整参考答案 + verdict（🟢🟡🔴），落盘失败不推进
- 记录命名 `interview/YYYY-MM-DD-阶段X-主题.md`，结束刷新 `interview/weak-areas.md`

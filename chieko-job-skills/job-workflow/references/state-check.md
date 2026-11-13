# 求职工作流状态检查逻辑

## 各阶段完成状态判断

### 阶段一：个人档案（profile）

已完成标志：
- `research/profile/self_profile.md` 存在且非空
- `research/profile/resume_base.md` 存在且非空

### 阶段二：实习调研（intern）

已完成标志：
- `research/intern/` 目录下有至少一个 `.md` 文件
- 或 `projects/intern/` 为空（无需调研）

### 阶段三：项目调研（project）

已完成标志：
- `research/personal/` 目录下有至少一个 `.md` 文件
- 或 `projects/personal/` 为空（无需调研）

### 阶段四：简历生成（resume）

已完成标志：
- `resume/output/` 目录下有 `.md` 文件

### 阶段五：模拟面试（interview）

已完成标志：
- `interview/` 目录下有 `.md` 文件（上次面试记录）

## 检查优先级

1. 检查每个阶段是否完成
2. 如果某个阶段未完成，提示用户该阶段需要执行
3. 如果所有阶段都已完成，提示用户可以选择重新执行特定阶段

## 状态面板输出格式

```
📋 求职工作流状态
═══════════════════════════════════
  ✅ 阶段一：个人档案    — research/profile/ 已就绪
  ✅ 阶段二：实习调研    — 已完成（N 个报告）
  ❌ 阶段三：项目调研    — research/personal/ 为空
  ❌ 阶段四：简历生成    — resume/output/ 为空
  ✅ 阶段五：模拟面试    — 已完成（上次面试日期）
```
# Git 工作流参考

## commit message 规范

- 前缀: feat/fix/docs/style/refactor/perf/chore
- 中文描述，简洁，不加括号补充细节
- 禁用符号: `—`（em dash）、`→`（arrow），用文字替代
  - 例: "BF→HNSW" 改为 "BF 改为 HNSW"
  - 例: "日志双写 — stderr" 改为 "日志双写 stderr"
  - 例: "阈值 0.85→0.80" 改为 "阈值 0.85 到 0.80"

## 拆分大 commit 为多个小 commit

```bash
# 方法：git rebase -i + edit + reset + 逐文件提交
GIT_SEQUENCE_EDITOR="sed -i 's/^pick <sha>/edit/'" git rebase -i <base>
git reset HEAD~
# 按文件分组 stage + commit
git add <file1> ... && git commit -m "feat: xxx"
git add <file2> ... && git commit -m "fix: yyy"
git rebase --continue
```

## 批量修改 commit message

```bash
# 用 filter-branch 批量替换
git filter-branch -f --msg-filter 'sed "s/old/new/g"' <base>..HEAD
```

## include/ 子目录规范

- include/{common,server,cache,backend,stats}/ 与 src/{common,server,cache,backend,stats}/ 一一对应
- 同模块内 include 用裸文件名，跨模块用 `"module/file.h"` 路径

## .gitignore 路径匹配陷阱

`project/` 会匹配根目录和所有子目录下的 `project/`（如 `research/project/`）。
如需仅匹配根目录，用 `/project/`。验证方式：`git check-ignore -v research/project/test.md`

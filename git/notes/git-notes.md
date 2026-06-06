# Git 学习笔记

## 常用命令速查

### 基础操作

```bash
# 初始化仓库
git init

# 克隆仓库
git clone https://github.com/user/repo.git

# 查看状态
git status

# 添加到暂存区
git add filename
git add .              # 添加所有改动

# 提交更改
git commit -m "提交信息"
git commit -am "提交信息"   # 跳过 add，直接提交已跟踪文件

# 查看历史
git log --oneline --graph --all
```

### 分支操作

```bash
# 创建并切换分支
git checkout -b feature-branch
git switch -c feature-branch   # 新语法

# 切换分支
git checkout main
git switch main                # 新语法

# 合并分支
git checkout main
git merge feature-branch

# 删除分支
git branch -d feature-branch   # 已合并
git branch -D feature-branch   # 强制删除
```

### 撤销与回退

| 场景 | 命令 |
|------|------|
| 撤销工作区修改 | `git checkout -- file` / `git restore file` |
| 撤销暂存区 | `git reset HEAD file` / `git restore --staged file` |
| 修改最后一次提交 | `git commit --amend` |
| 回退到指定版本 | `git reset --hard commit_id` |
| 查看所有操作记录 | `git reflog` |

### rebase vs merge

```bash
# merge: 保留完整历史，产生合并提交
git checkout main
git merge feature

# rebase: 变基，线性历史，更整洁
git checkout feature
git rebase main
git checkout main
git merge feature   # Fast-forward
```

**建议**: 本地开发用 rebase 整理提交，合并到主分支用 merge。

## 分支策略

### Git Flow

```
main        ●────●────●────●────●  (生产环境)
              \         /\        /
develop   ●──●──●──●──●──●──●──●  (开发环境)
                \      /\      /
feature/*     ●──●    ●──●    ●──●
                     /        /
release/*          ●──●     ●──●
                  /         /
hotfix/*       ●──●       ●──●
```

- `main`: 生产分支，只接受 release 和 hotfix 合并
- `develop`: 开发分支，功能分支从这里切出
- `feature/*`: 功能分支
- `release/*`: 发布分支
- `hotfix/*`: 紧急修复分支

### GitHub Flow（更简单，适合持续部署）

```
main  ●────●────●────●────●
        \    /\    /\    /
PR    ●──●  ●──●  ●──●  ●──●
```

1. 从 `main` 切出分支
2. 开发完成后提交 PR
3. Code Review 通过后合并到 `main`
4. 自动部署到生产环境

## 学习进度

- [x] 基础命令（add/commit/push/pull）
- [x] 分支管理（branch/checkout/merge）
- [x] 撤销与回退
- [x] rebase 使用
- [ ] Git Flow 工作流实践
- [ ] Cherry-pick / Stash 高级用法
- [ ] Git Hook 配置

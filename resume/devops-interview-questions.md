# DevOps 面试题汇总

> 收集整理的 DevOps/SRE 常见面试题，涵盖我已学习的技术栈

---

## 🔴 Linux 高频题

### 1. 常用命令
- `ps`, `top`, `htop` 查看进程的区别？
- `awk`, `sed`, `grep` 的使用场景？
- 如何查看磁盘占用？如何找到大文件？
- `lsof`, `netstat`, `ss` 查看网络连接的区别？

### 2. 进程与权限
- Linux 文件权限 `755`, `644` 分别代表什么？
- 如何给一个普通用户 sudo 权限？
- 进程间通信 (IPC) 有哪些方式？
- 什么是 inode？软链接和硬链接的区别？

### 3. Shell 脚本
- 如何写一个监控磁盘使用率超过 80% 报警的脚本？
- `$*`, `$@`, `$#`, `$?` 分别代表什么？
- 如何实现每天凌晨 2 点自动备份日志？

**我的答案参考**: [../linux/notes/linux-interview.md](../linux/notes/linux-interview.md)

---

## 🐳 Docker 高频题

### 1. 基础概念
- 镜像 (Image) 和容器 (Container) 的区别？
- Dockerfile 中 `CMD`, `ENTRYPOINT`, `RUN` 的区别？
- `COPY` 和 `ADD` 的区别？
- 容器的网络模式有哪些？bridge/host/none/container 的区别？

### 2. 进阶
- 如何优化 Docker 镜像体积？（多阶段构建、Alpine 基础镜像）
- 容器数据持久化的方式？Volume vs Bind Mount？
- `docker-compose` 是做什么的？和 Kubernetes 的区别？

**我的实践**: [../docker/projects/](../docker/projects/)

---

## ☸️ Kubernetes 高频题

### 1. 基础概念
- Pod、Deployment、Service、ReplicaSet 的关系？
- K8s 中如何实现服务发现？
- `kubectl rollout undo` 是做什么的？
- Pod 的生命周期有哪些状态？

### 2. 进阶
- K8s 的网络模型 (CNI) 了解哪些？Flannel/Calico 区别？
- 什么是 Helm？解决了什么问题？
- Ingress 和 Service 的区别？
- K8s 的滚动更新策略有哪些？

**我的实践**: [../kubernetes/manifests/](../kubernetes/manifests/)

---

## 🔧 Jenkins 高频题

### 1. 基础
- Jenkins Pipeline 的两种语法？（声明式 vs 脚本式）
- 如何实现 Jenkins 流水线触发？（定时、Webhook、上游任务）
- Jenkins Master/Slave (Agent) 架构的优势？

### 2. 实践
- 如何写一个包含 "构建→测试→部署" 的 Jenkinsfile？
- Blue Ocean 是什么？

**我的实践**: [../jenkins/pipelines/](../jenkins/pipelines/)

---

## 🐍 Python 高频题

### 1. 基础
- Python 中列表和元组的区别？
- `*args` 和 `**kwargs` 的作用？
- 装饰器 (Decorator) 是什么？

### 2. 运维场景
- 如何用 Python 调用 REST API？
- 如何用 Python 处理 YAML/JSON 配置文件？
- 如何用 Python 批量操作文件？

**我的实践**: [../python/scripts/](../python/scripts/)

---

## 🌐 Nginx 高频题

### 1. 基础
- 正向代理和反向代理的区别？
- Nginx 负载均衡的策略有哪些？
- `location` 匹配规则的优先级？

### 2. 配置
- 如何配置 HTTPS？
- 如何实现静态资源缓存？
- 如何限制 IP 访问频率？

**我的实践**: [../nginx/configs/](../nginx/configs/)

---

## 🔀 Git 高频题

### 1. 基础
- `git merge` 和 `git rebase` 的区别？
- `git reset` 的三种模式？（soft/mixed/hard）
- 如何撤销已经 push 的 commit？

### 2. 工作流
- Git Flow 和 GitHub Flow 的区别？
- 如何解决代码冲突？
- `git cherry-pick` 的使用场景？

**我的笔记**: [../git/notes/](../git/notes/)

---

## 📌 综合/场景题

1. **设计一个 CI/CD 流水线** — 从代码提交到生产部署的完整流程
2. **线上服务宕机了，如何排查？** — 从监控、日志、资源、网络逐层排查
3. **如何实现灰度发布？** — K8s + Ingress/Nginx 权重分流
4. **Docker 容器无法启动怎么排查？** — 查看日志、检查端口冲突、检查镜像
5. **K8s Pod 一直处于 Pending 状态原因？** — 资源不足、镜像拉取失败、调度失败

---

## 💡 面试技巧

1. **STAR 法则**: Situation → Task → Action → Result
2. **不会的如实说**: "这个我还没深入，但我了解过...我可以学"
3. **引导到你熟悉的领域**: "这个我不太熟，但我做过类似的项目..."
4. **展示学习能力**: 强调你如何查文档、看官方文档解决问题

---

*持续更新中...*

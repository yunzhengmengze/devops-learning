# DevOps 学习之旅 🚀

> 记录我的 DevOps 学习过程，从基础到实战，目标：拿到第一份 DevOps 实习！

---

## 📋 当前技术栈

| 技术 | 掌握程度 | 状态 |
|------|---------|------|
| Linux | 基础 | ✅ 已完成 |
| Docker | 基础 | ✅ 已完成 |
| Kubernetes (K8s) | 基础 | ✅ 已完成 |
| Jenkins | 基础 | ✅ 已完成 |
| Python | 基础 | ✅ 已完成 |
| Nginx | 基础 | ✅ 已完成 |
| Git | 基础 | ✅ 已完成 |

---

## 🎯 实习求职评估

### ✅ 你已经具备的条件

**可以投递实习了！** 很多公司的 DevOps/SRE/平台工程实习生岗位要求：

1. **熟悉 Linux 系统操作** — 你能操作文件、管理进程、写 Shell 脚本
2. **了解容器化技术** — 你会打 Docker 镜像、跑容器
3. **了解 CI/CD 流程** — 你知道 Jenkins 流水线怎么配
4. **有版本控制意识** — 你会用 Git 管理代码
5. **会一门脚本语言** — Python 可以写自动化脚本

### 📍 适合投递的岗位关键词
- DevOps 实习生
- SRE (站点可靠性工程) 实习生
- 运维开发实习生
- 平台工程实习生
- 云原生工程师实习生

### 💡 求职建议

1. **现在就投，不要等"准备好"** — 实习就是去学习的，基础够了就可以投
2. **突出你的项目/笔记** — 把这个 GitHub 仓库写到简历里
3. **准备面试常见问题**：
   - Linux：进程管理、权限、常用命令、Shell 脚本
   - Docker：镜像 vs 容器、Dockerfile 指令、数据卷、网络
   - K8s：Pod/Deployment/Service 的区别、滚动更新
   - Jenkins：Pipeline 语法、触发方式、流水线阶段
   - Git：分支策略、冲突解决、rebase vs merge
4. **英语阅读能力** — 很多文档是英文的，面试可能也会考

---

## 🗺️ 下一阶段学习路线

### 第一阶段：巩固基础 + 面试准备（1-2 周）

| 技术 | 需要补充的内容 | 优先级 |
|------|--------------|--------|
| **Linux** | Shell 脚本编程、systemd、日志分析 (awk/sed)、性能排查 | ⭐⭐⭐ 高 |
| **Docker** | 多阶段构建、Docker Compose、网络模式、镜像优化 | ⭐⭐⭐ 高 |
| **K8s** | Helm 包管理、ConfigMap/Secret、持久化存储、Ingress | ⭐⭐⭐ 高 |
| **Jenkins** | Pipeline as Code (Jenkinsfile)、Blue Ocean、权限管理 | ⭐⭐ 中 |
| **Python** | 编写运维脚本、调用 API (如 K8s Python client)、Flask 小应用 | ⭐⭐ 中 |
| **Nginx** | 反向代理、负载均衡、HTTPS 配置、Location 匹配规则 | ⭐⭐ 中 |
| **Git** | 分支管理策略 (Git Flow/GitHub Flow)、标签、cherry-pick | ⭐⭐ 中 |

### 第二阶段：扩展技能树（2-4 周）

| 技术 | 为什么学 | 重要性 |
|------|---------|--------|
| **Terraform** | 基础设施即代码 (IaC)，云资源自动化管理 | ⭐⭐⭐ 高 |
| **Ansible** | 配置管理、批量服务器运维 | ⭐⭐⭐ 高 |
| **Prometheus + Grafana** | 监控告警体系，DevOps 核心能力 | ⭐⭐⭐ 高 |
| **云服务商 (AWS/阿里云/腾讯云)** | EC2/ECS、VPC、SLB、OSS 等基础服务 | ⭐⭐⭐ 高 |
| **GitHub Actions / GitLab CI** | 现代 CI/CD，和 Jenkins 互补 | ⭐⭐ 中 |
| **Helm** | K8s 包管理，实际工作必备 | ⭐⭐ 中 |

### 第三阶段：进阶与实战（持续）

- **Service Mesh** (Istio/Linkerd) — 微服务流量治理
- **GitOps** (ArgoCD/Flux) — 声明式持续交付
- **混沌工程** (Chaos Mesh/Litmus) — 系统韧性测试
- **FinOps** — 云成本优化

---

## 📁 仓库结构

```
.
├── README.md                 # 本文件：学习路线与求职指南
├── resume/                   # 简历模板与面试题
│   ├── devops-interview-questions.md
│   └── resume-template.md
├── linux/                    # Linux 学习笔记与脚本
│   ├── notes/
│   └── scripts/
├── docker/                   # Docker 示例与笔记
│   ├── notes/
│   └── projects/
├── kubernetes/               # K8s 配置与笔记
│   ├── notes/
│   └── manifests/
├── jenkins/                  # Jenkins Pipeline 示例
│   ├── notes/
│   └── pipelines/
├── python/                   # Python 运维脚本
│   ├── notes/
│   └── scripts/
├── nginx/                    # Nginx 配置示例
│   ├── notes/
│   └── configs/
├── git/                      # Git 工作流与笔记
│   └── notes/
├── terraform/                # Terraform 基础设施代码 (待学习)
├── ansible/                  # Ansible Playbooks (待学习)
├── prometheus-grafana/       # 监控告警配置 (待学习)
└── .github/
    └── workflows/            # GitHub Actions CI 示例
```

---

## 🛠️ 快速开始

1. 克隆本仓库：
   ```bash
   git clone https://github.com/YOUR_USERNAME/devops-learning.git
   cd devops-learning
   ```

2. 查看各技术目录下的 `README.md` 了解详情

3. 运行示例项目：
   ```bash
   cd docker/projects/flask-app
   docker-compose up -d
   ```

---

## 📊 学习进度追踪

- [ ] Linux Shell 脚本实战
- [ ] Docker 多阶段构建优化
- [ ] K8s 完整应用部署 (Deployment + Service + Ingress)
- [ ] Jenkins Pipeline as Code
- [ ] Python 自动化运维脚本集
- [ ] Nginx HTTPS + 反向代理实战
- [ ] Terraform 部署阿里云/腾讯云资源
- [ ] Ansible 批量服务器配置
- [ ] Prometheus + Grafana 监控搭建
- [ ] GitHub Actions CI/CD 流水线

---

## 🔗 推荐学习资源

| 类型 | 资源 |
|------|------|
| 书籍 | 《凤凰项目》《DevOps 实践指南》《Kubernetes 权威指南》 |
| 视频 | B站: 尚硅谷 DevOps、K8s 教程 |
| 文档 | [Docker Docs](https://docs.docker.com), [K8s Docs](https://kubernetes.io/docs) |
| 刷题 | [Linux 命令行](https://linuxjourney.com), [KodeKloud](https://kodekloud.com) |
| 证书 | CKA (Kubernetes管理员) — 加分项 |

---

## 🤝 参与贡献

欢迎提交 Issue 和 PR 一起交流学习！

---

*Created with ❤️ by [Your Name]*
*Last Updated: 2026-06-06*

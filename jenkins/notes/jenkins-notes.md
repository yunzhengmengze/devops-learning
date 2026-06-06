# Jenkins 学习笔记

## 核心概念

- **Job/Item**: 构建任务
- **Pipeline**: 流水线，将整个 CI/CD 流程代码化
- **Node/Agent**: 执行构建的节点（Slave）
- **Master**: Jenkins 主服务器，负责调度
- **Plugin**: 插件扩展功能

## Pipeline 两种语法

### 1. 声明式 Pipeline (推荐)

```groovy
pipeline {
    agent any
    stages {
        stage('Build') {
            steps {
                sh 'make build'
            }
        }
        stage('Test') {
            steps {
                sh 'make test'
            }
        }
        stage('Deploy') {
            steps {
                sh 'make deploy'
            }
        }
    }
}
```

### 2. 脚本式 Pipeline

```groovy
node {
    stage('Build') {
        sh 'make build'
    }
    stage('Test') {
        sh 'make test'
    }
}
```

## 常用步骤

| 步骤 | 说明 |
|------|------|
| `sh` | 执行 Shell 命令 |
| `echo` | 打印信息 |
| `checkout` | 拉取代码 |
| `stash/unstash` | 跨节点传递文件 |
| `archiveArtifacts` | 归档构建产物 |
| `junit` | 收集测试报告 |

## 触发方式

1. **手动触发**: 点击"立即构建"
2. **定时触发**: `H 2 * * *` (每天凌晨2点)
3. **Webhook 触发**: Git 提交后自动触发
4. **上游任务触发**: 其他 Job 完成后触发

## 学习进度

- [x] Jenkins 基础安装与配置
- [x] 自由风格项目 (Freestyle)
- [x] Pipeline 基础语法
- [ ] Pipeline 多分支流水线
- [ ] Blue Ocean 可视化
- [ ] 权限管理与角色分配

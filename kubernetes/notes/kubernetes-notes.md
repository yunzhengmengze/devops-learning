# Kubernetes 学习笔记

## 核心概念

| 概念 | 说明 |
|------|------|
| Pod | K8s 最小调度单元，包含一个或多个容器 |
| Deployment | 管理 Pod 的副本集，支持滚动更新 |
| ReplicaSet | 确保指定数量的 Pod 副本在运行 |
| Service | 为一组 Pod 提供稳定的网络访问入口 |
| Ingress | 集群外部 HTTP/HTTPS 路由到集群内部 Service |
| ConfigMap | 存储非敏感配置数据 |
| Secret | 存储敏感数据（密码、Token 等） |
| Namespace | 资源隔离的虚拟集群 |
| PersistentVolume | 持久化存储 |

## 常用命令

```bash
# 查看资源
kubectl get pods
kubectl get deployments
kubectl get services
kubectl get ingress

# 查看详情
kubectl describe pod pod-name
kubectl logs -f pod-name
kubectl exec -it pod-name -- /bin/bash

# 应用配置
kubectl apply -f manifest.yaml
kubectl delete -f manifest.yaml

# 缩放副本
kubectl scale deployment app --replicas=5

# 滚动更新
kubectl set image deployment/app app=nginx:1.20
kubectl rollout status deployment/app
kubectl rollout undo deployment/app
```

## Pod 状态排查

| 状态 | 原因 | 排查方向 |
|------|------|---------|
| Pending | 调度失败 | 资源不足、节点污点、镜像拉取问题 |
| CrashLoopBackOff | 容器反复崩溃 | 查看日志、检查启动命令 |
| ImagePullBackOff | 镜像拉取失败 | 镜像名/标签错误、仓库权限 |
| Terminating | 正在终止 | 强制删除: `--force --grace-period=0` |

## 学习进度

- [x] Pod、Deployment、Service 基础资源
- [x] Ingress 配置
- [ ] ConfigMap / Secret 使用
- [ ] 持久化存储 (PV/PVC)
- [ ] Helm 包管理
- [ ] HPA 自动扩缩容

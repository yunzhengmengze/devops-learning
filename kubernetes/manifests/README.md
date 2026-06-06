# Kubernetes 应用部署示例

## 部署步骤

```bash
# 1. 创建命名空间
kubectl apply -f namespace.yaml

# 2. 部署应用
kubectl apply -f deployment.yaml

# 3. 创建 Service
kubectl apply -f service.yaml

# 4. 创建 Ingress（需要集群已安装 Ingress Controller）
kubectl apply -f ingress.yaml

# 5. 查看部署状态
kubectl get all -n devops-demo

# 6. 查看 Pod 日志
kubectl logs -f deployment/flask-app -n devops-demo
```

## 文件说明

| 文件 | 资源类型 | 说明 |
|------|---------|------|
| `namespace.yaml` | Namespace | 隔离的虚拟集群环境 |
| `deployment.yaml` | Deployment | 管理 3 个 Pod 副本，支持滚动更新 |
| `service.yaml` | Service | 为 Pod 提供 ClusterIP 访问入口 |
| `ingress.yaml` | Ingress | 外部 HTTP 路由到内部 Service |

## 关键配置说明

### Deployment
- **replicas: 3** — 保持 3 个 Pod 副本
- **RollingUpdate** — 零停机滚动更新
- **resources** — 设置资源请求和限制
- **livenessProbe** — 存活探针，失败则重启容器
- **readinessProbe** — 就绪探针，未就绪不接收流量

### Service
- **ClusterIP** — 集群内部访问，如需外部访问可改为 NodePort 或 LoadBalancer

### Ingress
- 需要集群安装 Ingress Controller（如 nginx-ingress）
- 本地测试需配置 hosts: `127.0.0.1 devops-demo.local`

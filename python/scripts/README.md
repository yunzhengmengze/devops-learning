# Python 运维脚本合集

> 使用 Python 编写的自动化运维脚本

## 脚本列表

| 脚本 | 功能 | 依赖 |
|------|------|------|
| [health_check.py](./health_check.py) | HTTP 服务健康检查 | requests |

## 环境准备

```bash
# 创建虚拟环境
python -m venv venv
source venv/bin/activate  # Linux/Mac
# venv\Scripts\activate  # Windows

# 安装依赖
pip install requests pyyaml
```

## 使用示例

```bash
# 健康检查
python health_check.py
```

## 计划编写

- [x] 健康检查脚本
- [ ] 日志分析脚本
- [ ] K8s 资源清理脚本
- [ ] 阿里云/腾讯云 API 操作脚本

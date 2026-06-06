# Python 运维学习笔记

## 常用运维场景

### 1. 文件与目录操作

```python
import os
import shutil

# 遍历目录
for root, dirs, files in os.walk('/var/log'):
    for file in files:
        if file.endswith('.log'):
            print(os.path.join(root, file))

# 复制/移动/删除
shutil.copy('source.txt', 'dest.txt')
shutil.move('old.txt', 'new.txt')
os.remove('file.txt')
```

### 2. 执行系统命令

```python
import subprocess

# 执行命令并获取输出
result = subprocess.run(['df', '-h'], capture_output=True, text=True)
print(result.stdout)

# 执行 Shell 命令
subprocess.run('ls -la | grep log', shell=True)
```

### 3. 处理 YAML/JSON

```python
import yaml
import json

# 读取 YAML
with open('config.yaml', 'r') as f:
    config = yaml.safe_load(f)

# 写入 JSON
with open('output.json', 'w') as f:
    json.dump(config, f, indent=2)
```

### 4. 调用 REST API

```python
import requests

response = requests.get('https://api.github.com/user', headers={
    'Authorization': 'token YOUR_TOKEN'
})
print(response.json())
```

### 5. 操作 Kubernetes

```python
from kubernetes import client, config

config.load_kube_config()
v1 = client.CoreV1Api()
pods = v1.list_pod_for_all_namespaces()
for pod in pods.items:
    print(f"{pod.metadata.namespace}/{pod.metadata.name}")
```

## 学习进度

- [x] Python 基础语法
- [x] 文件与目录操作
- [x] 执行系统命令
- [x] 处理 YAML/JSON
- [ ] 多线程/异步编程
- [ ] Flask Web 开发
- [ ] Kubernetes Python Client

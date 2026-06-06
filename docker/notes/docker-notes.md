# Docker 学习笔记

## 核心概念

- **镜像 (Image)**: 只读模板，包含运行应用所需的所有内容
- **容器 (Container)**: 镜像的运行实例，相互隔离
- **仓库 (Registry)**: 存储和分发镜像的地方，如 Docker Hub

## 常用命令

```bash
# 镜像操作
docker pull nginx:latest
docker images
docker rmi image_id

# 容器操作
docker run -d -p 80:80 --name my-nginx nginx
docker ps
docker ps -a
docker stop my-nginx
docker start my-nginx
docker rm my-nginx

# 进入容器
docker exec -it my-nginx /bin/bash

# 查看日志
docker logs -f my-nginx

# 构建镜像
docker build -t my-app:1.0 .

# 保存/加载镜像
docker save -o my-app.tar my-app:1.0
docker load -i my-app.tar
```

## Dockerfile 指令速查

| 指令 | 说明 |
|------|------|
| `FROM` | 基础镜像 |
| `RUN` | 执行命令 |
| `COPY` | 复制文件（推荐） |
| `ADD` | 复制文件（支持URL/自动解压） |
| `CMD` | 容器启动默认命令 |
| `ENTRYPOINT` | 容器启动执行命令 |
| `ENV` | 环境变量 |
| `EXPOSE` | 暴露端口 |
| `VOLUME` | 数据卷 |
| `WORKDIR` | 工作目录 |

## 多阶段构建（优化镜像体积）

```dockerfile
# 构建阶段
FROM python:3.11-slim as builder
WORKDIR /app
COPY requirements.txt .
RUN pip install --user -r requirements.txt

# 运行阶段
FROM python:3.11-alpine
WORKDIR /app
COPY --from=builder /root/.local /root/.local
COPY . .
ENV PATH=/root/.local/bin:$PATH
CMD ["python", "app.py"]
```

## Docker Compose

```yaml
version: '3.8'
services:
  web:
    build: .
    ports:
      - "5000:5000"
    depends_on:
      - redis
  redis:
    image: redis:alpine
```

```bash
docker-compose up -d
docker-compose down
docker-compose ps
```

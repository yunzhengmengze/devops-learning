# Flask Demo App

> 一个用于学习 Docker 容器化的 Python Flask 示例应用

## 技术栈

- Python 3.11 + Flask
- Gunicorn (WSGI 服务器)
- Redis (缓存/消息队列)
- Nginx (反向代理)

## 快速开始

### 1. 本地运行

```bash
# 安装依赖
pip install -r requirements.txt

# 运行开发服务器
python app.py
```

访问: http://localhost:5000

### 2. Docker 运行

```bash
# 构建镜像
docker build -t devops-flask-app .

# 运行容器
docker run -d -p 5000:5000 --name flask-app devops-flask-app

# 查看日志
docker logs -f flask-app
```

### 3. Docker Compose 运行

```bash
# 启动所有服务（Flask + Redis + Nginx）
docker-compose up -d

# 查看状态
docker-compose ps

# 停止服务
docker-compose down
```

访问: http://localhost

## API 接口

| 路径 | 说明 |
|------|------|
| `GET /` | 欢迎信息 |
| `GET /health` | 健康检查 |
| `GET /info` | 应用信息 |

## 项目亮点

- ✅ 使用多阶段构建优化 Docker 镜像体积
- ✅ 包含健康检查 (HEALTHCHECK)
- ✅ 使用 Gunicorn 运行生产环境
- ✅ Docker Compose 编排多容器应用
- ✅ Nginx 反向代理配置

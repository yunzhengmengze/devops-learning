# Nginx 学习笔记

## 核心功能

1. **反向代理**: 接收客户端请求，转发到后端服务器
2. **负载均衡**: 将请求分发到多个后端服务器
3. **静态资源服务**: 高效提供 HTML/CSS/JS/图片等
4. **HTTPS/SSL**: 提供安全的加密通信
5. **缓存**: 缓存后端响应，减少服务器压力

## 常用命令

```bash
# 测试配置语法
nginx -t

# 启动/停止/重载
systemctl start nginx
systemctl stop nginx
systemctl reload nginx   # 热重载，不中断服务
systemctl restart nginx

# 查看版本
nginx -v
nginx -V   # 详细编译参数
```

## 配置文件结构

```
/etc/nginx/
├── nginx.conf          # 主配置
├── conf.d/             # 站点配置目录
│   └── default.conf    # 默认站点
└── sites-enabled/      # 启用的站点 (Ubuntu)
```

## Location 匹配规则

| 匹配符 | 优先级 | 说明 |
|--------|--------|------|
| `=` | 1 | 精确匹配 |
| `^~` | 2 | 前缀匹配，匹配到后停止正则搜索 |
| `~` | 3 | 正则匹配（区分大小写） |
| `~*` | 3 | 正则匹配（不区分大小写） |
| 无 | 4 | 普通前缀匹配 |

```nginx
location = /exact { ... }       # 精确匹配
location ^~ /static/ { ... }    # 前缀匹配
location ~ \.(gif|jpg|png)$ { ... }  # 正则匹配
location / { ... }              # 通用匹配
```

## 负载均衡策略

```nginx
upstream backend {
    # 轮询 (默认)
    server 192.168.1.10:8080;
    server 192.168.1.11:8080;

    # 权重
    server 192.168.1.10:8080 weight=5;
    server 192.168.1.11:8080 weight=1;

    # IP 哈希（会话保持）
    ip_hash;

    # 最少连接
    least_conn;
}
```

## 学习进度

- [x] 基础反向代理配置
- [x] 负载均衡配置
- [ ] HTTPS/SSL 配置
- [ ] 静态资源缓存优化
- [ ] 限流与访问控制

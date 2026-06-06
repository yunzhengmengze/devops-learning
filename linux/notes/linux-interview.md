# Linux 面试知识点总结

## 文件系统与权限

```bash
# 查看文件权限
ls -l file.txt
# 输出: -rw-r--r-- 1 user group 1234 Jun 6 10:00 file.txt
# 含义: 文件类型|所有者权限|组权限|其他用户权限

# 修改权限
chmod 755 script.sh    # rwxr-xr-x
chmod u+x script.sh    # 给所有者添加执行权限

# 修改属主
chown user:group file.txt

# 特殊权限
chmod u+s binary        # SUID
chmod g+s directory     # SGID
chmod +t directory      # Sticky Bit
```

## 进程管理

```bash
# 查看进程
ps aux | grep nginx
pgrep nginx

# 实时进程监控
top
htop  # 更友好

# 查看端口占用
netstat -tlnp
ss -tlnp
lsof -i :8080

# 发送信号
kill -9 PID      # 强制终止
kill -15 PID     # 优雅终止 (SIGTERM)
kill -1 PID      # 重载配置 (SIGHUP)
```

## 磁盘与内存

```bash
# 磁盘使用
df -h
du -sh /var/log          # 查看目录总大小
du -ah /var/log | sort -rh | head -n 10  # 找出大文件

# 内存使用
free -h
cat /proc/meminfo

# 查找大文件
find / -type f -size +100M -exec ls -lh {} \;
```

## 网络

```bash
# 测试连通性
ping google.com
traceroute google.com

# DNS 查询
nslookup google.com
dig google.com

# 抓包
tcpdump -i eth0 port 80
```

## 日志分析

```bash
# 实时查看日志
tail -f /var/log/nginx/access.log

# 统计 IP 访问次数
awk '{print $1}' access.log | sort | uniq -c | sort -rn | head -n 10

# 查找错误
grep "ERROR" app.log | awk '{print $4}' | sort | uniq -c

# 统计状态码
awk '{print $9}' access.log | sort | uniq -c
```

## Systemd 服务管理

```bash
# 服务操作
systemctl start nginx
systemctl stop nginx
systemctl restart nginx
systemctl reload nginx
systemctl enable nginx   # 开机自启
systemctl disable nginx  # 关闭自启
systemctl status nginx

# 查看日志
journalctl -u nginx -f
journalctl --since "1 hour ago"
```

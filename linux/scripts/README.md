# Linux 运维脚本合集

> 学习过程中编写的实用 Shell 脚本，用于自动化运维任务

## 脚本列表

| 脚本 | 功能 | 用法 |
|------|------|------|
| [disk_monitor.sh](./disk_monitor.sh) | 磁盘使用率监控 | `./disk_monitor.sh 80` |
| [backup.sh](./backup.sh) | 日志/文件备份 | `./backup.sh /var/log /backup 7` |

## 使用方式

```bash
# 添加执行权限
chmod +x disk_monitor.sh
chmod +x backup.sh

# 添加到 crontab 定时执行
crontab -e

# 每天凌晨 2 点执行备份
0 2 * * * /path/to/backup.sh /var/log /backup/log 7

# 每小时检查一次磁盘
0 * * * * /path/to/disk_monitor.sh 80
```

## 学习计划

- [x] 基础命令与文件操作
- [x] Shell 脚本编写
- [ ] awk/sed 高级文本处理
- [ ] systemd 服务编写
- [ ] 性能排查脚本 (CPU/内存/IO)

#!/bin/bash
# ============================================================
# 磁盘监控脚本
# 功能: 监控磁盘使用率，超过阈值时发送告警
# 用法: ./disk_monitor.sh [阈值百分比，默认80]
# ============================================================

THRESHOLD=${1:-80}
LOG_FILE="/var/log/disk_monitor.log"
DATE=$(date '+%Y-%m-%d %H:%M:%S')

# 获取磁盘使用率（排除 tmpfs 等虚拟文件系统）
df -h | awk -v threshold="$THRESHOLD" 'NR>1 && /^\/dev/ {
    gsub(/%/,"",$5)
    if ($5 >= threshold) {
        printf "%s [WARNING] 磁盘 %s 使用率 %d%%，超过阈值 %d%%\n", date, $6, $5, threshold
    }
}' date="$DATE" >> "$LOG_FILE"

# 简单输出到控制台
df -h | awk -v threshold="$THRESHOLD" 'NR>1 && /^\/dev/ {
    gsub(/%/,"",$5)
    if ($5 >= threshold) {
        print "⚠️ 磁盘", $6, "使用率", $5"%", "超过阈值", threshold"%"
    }
}' date="$DATE"

#!/bin/bash
# ============================================================
# 日志备份脚本
# 功能: 压缩备份指定目录，保留最近 N 天的备份
# 用法: ./backup.sh /var/log /backup/log 7
# ============================================================

SOURCE_DIR=${1:-/var/log}
BACKUP_DIR=${2:-/backup}
KEEP_DAYS=${3:-7}
DATE=$(date +%Y%m%d_%H%M%S)
HOSTNAME=$(hostname)
BACKUP_FILE="${BACKUP_DIR}/backup_${HOSTNAME}_${DATE}.tar.gz"

# 创建备份目录
mkdir -p "$BACKUP_DIR"

# 执行备份
echo "[$DATE] 开始备份 $SOURCE_DIR ..."
tar -czf "$BACKUP_FILE" -C "$SOURCE_DIR" .

if [ $? -eq 0 ]; then
    echo "[$DATE] 备份成功: $BACKUP_FILE"
else
    echo "[$DATE] 备份失败!"
    exit 1
fi

# 清理旧备份
echo "清理 $KEEP_DAYS 天前的旧备份..."
find "$BACKUP_DIR" -name "backup_*.tar.gz" -mtime +$KEEP_DAYS -delete

echo "备份任务完成"

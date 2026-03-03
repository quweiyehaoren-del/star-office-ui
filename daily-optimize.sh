#!/bin/bash
# Star Office UI - 每日优化定时任务
# 每天晚上 8:00 自动执行

LOG_FILE="/Users/a123/Downloads/Star-Office-UI-master/daily-optimize.log"

echo "========== $(date) 开始每日优化 ==========" >> $LOG_FILE

# 1. 同步最新代码
cd /Users/a123/Downloads/Star-Office-UI-master
git pull origin main >> $LOG_FILE 2>&1

# 2. 记录当日工作汇总
DATE=$(date +%Y-%m-%d)
MEMORY_FILE="/Users/a123/.openclaw/workspace/memory/${DATE}.md"

if [ -f "$MEMORY_FILE" ]; then
    echo "📝 当日工作汇总:" >> $LOG_FILE
    head -20 "$MEMORY_FILE" >> $LOG_FILE
fi

# 3. 检查状态同步
curl -s http://127.0.0.1:18791/openclaw-status >> $LOG_FILE 2>&1

# 4. 重启服务确保最新
pkill -f "python.*app.py" 2>/dev/null
cd /Users/a123/Downloads/Star-Office-UI-master/backend
python3 app.py >> /tmp/star.log 2>&1 &

echo "========== $(date) 优化完成 ==========" >> $LOG_FILE
echo "" >> $LOG_FILE

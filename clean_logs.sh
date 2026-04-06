#!/bin/bash
# 脚本功能：清理指定目录下超过 7 天的 .log 文件

# 定义变量
LOG_DIR="/var/log/my_app_logs" # 建议用自定义测试目录
DAYS=7
LOG_FILE="/var/log/clean_logs.log"

# 如果测试目录不存在，则创建并生成几个旧文件用于测试
mkdir -p $LOG_DIR
touch -d "10 days ago" $LOG_DIR/old_test.log
touch $LOG_DIR/new_test.log

echo "---------- $(date +'%Y-%m-%d %H:%M:%S') 开始清理日志 ----------" >> $LOG_FILE

# 核心命令：查找并删除
# -type f: 找文件
# -name "*.log": 匹配后缀
# -mtime +$DAYS: 修改时间大于7天
# -delete: 直接删除
find "$LOG_DIR" -type f -name "*.log" -mtime +$DAYS -delete

# 记录执行结果
if [ $? -eq 0 ]; then
    echo "清理成功。已清理超过 $DAYS 天的日志。" >> $LOG_FILE
else
    echo "清理失败，请检查权限或路径。" >> $LOG_FILE
fi

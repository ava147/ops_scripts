#!/bin/bash
# 脚本功能：检查服务状态，死掉则拉起

SERVICES=("nginx" "mysql")
LOG_FILE="/var/log/service_monitor.log"

for svc in "${SERVICES[@]}"; do
    # 使用 systemctl is-active 检查状态 (-q 表示静默模式)
    if ! systemctl is-active -q "$svc"; then
        echo "$(date +'%Y-%m-%d %H:%M:%S') [WARNING] $svc 服务宕机，尝试重启..." >> $LOG_FILE
        
        # 尝试重启服务
        systemctl restart "$svc"
        
        # 再次检查是否重启成功
        sleep 2
        if systemctl is-active -q "$svc"; then
            echo "$(date +'%Y-%m-%d %H:%M:%S') [INFO] $svc 重启成功！" >> $LOG_FILE
        else
            echo "$(date +'%Y-%m-%d %H:%M:%S') [ERROR] $svc 重启失败，需人工介入！" >> $LOG_FILE
            # 这里可以进阶：加入发送邮件告警的逻辑
        fi
    fi
done

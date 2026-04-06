#!/bin/bash
# 脚本功能：系统资源巡检

REPORT_FILE="/tmp/sys_report_$(date +%F).txt"

echo "================ 系统巡检报告 ================" > $REPORT_FILE
echo "巡检时间: $(date +'%Y-%m-%d %H:%M:%S')" >> $REPORT_FILE
echo "主机名: $(hostname)" >> $REPORT_FILE
echo "=============================================" >> $REPORT_FILE

# 1. CPU 负载 (取 uptime 最后的 load average)
echo -e "\n[1. CPU 负载]" >> $REPORT_FILE
uptime | awk -F'load average:' '{ print $2 }' >> $REPORT_FILE

# 2. 内存使用率 (free -m)
echo -e "\n[2. 内存使用情况 (MB)]" >> $REPORT_FILE
free -m | grep -E "Mem|Swap" >> $REPORT_FILE

# 3. 磁盘使用率 (df -h)
echo -e "\n[3. 磁盘空间 (使用率 > 80% 需要注意)]" >> $REPORT_FILE
df -h | grep -E "^/dev/" >> $REPORT_FILE

# 4. 网络连接数 (ss 命令比 netstat 更高效)
echo -e "\n[4. 网络连接状态]" >> $REPORT_FILE
echo "ESTABLISHED (已建立连接数): $(ss -s | grep estab | awk '{print $4}' | cut -d',' -f1)" >> $REPORT_FILE
echo "TIME_WAIT 数: $(ss -ant | grep TIME-WAIT | wc -l)" >> $REPORT_FILE

echo -e "\n================ 巡检结束 ================" >> $REPORT_FILE

echo "巡检完成，报告已生成：$REPORT_FILE"
cat $REPORT_FILE

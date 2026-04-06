# Linux Automated Operations Scripts (Linux 自动化运维脚本集)

本项目包含日常 Linux 服务器运维中常用的自动化脚本，旨在减少重复性劳动，提高运维效率。
技术栈：Shell / Python / Crontab

## 脚本列表与功能说明

### 1. 自动日志清理 (`clean_logs.sh`)
- **功能**: 定时清理指定目录下超过 7 天的 `.log` 文件，释放磁盘空间。
- **部署**: 配置 `crontab -e` 每日凌晨 2 点执行。

### 2. 服务健康检查自愈 (`health_check.sh`)
- **功能**: 监控 Nginx / MySQL 等核心服务，发现宕机自动尝试拉起，并记录日志。
- **部署**: 配置 `crontab -e` 每 5 分钟轮询一次。

### 3. 系统资源巡检 (`sys_check.sh`)
- **功能**: 一键提取 CPU 负载、内存、磁盘使用率、TCP 连接状态等核心指标，生成格式化报告。
- **使用**: 直接执行 `./sys_check.sh`，报告默认输出至 `/tmp` 目录。

### 4. 批量用户创建工具 (`create_users.py`)
- **功能**: 读取 `users.csv` 配置文件，自动创建用户组、系统用户并配置默认密码，支持异常捕获与幂等性校验（避免重复创建）。
- **使用**: `sudo python3 create_users.py`


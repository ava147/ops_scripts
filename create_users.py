#!/usr/bin/env python3
# -*- coding: utf-8 -*-
import csv
import subprocess
import sys

CSV_FILE = 'users.csv'

def run_cmd(cmd):
    """执行 Shell 命令并返回结果"""
    try:
        subprocess.run(cmd, shell=True, check=True, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
        return True
    except subprocess.CalledProcessError as e:
        print(f"命令执行失败: {cmd}\n错误信息: {e.stderr.decode('utf-8')}")
        return False

def main():
    # 检查是否以 root 权限运行
    if subprocess.getoutput('id -u') != '0':
        print("错误: 请使用 sudo 或 root 权限运行此脚本！")
        sys.exit(1)

    try:
        with open(CSV_FILE, mode='r', encoding='utf-8') as file:
            reader = csv.DictReader(file)
            for row in reader:
                user = row.get('username').strip()
                pwd = row.get('password').strip()
                group = row.get('group').strip()

                # 1. 创建用户组（如果不存在）
                if not run_cmd(f"getent group {group}"):
                    run_cmd(f"groupadd {group}")
                    print(f"[*] 创建用户组: {group}")

                # 2. 创建用户并加入组
                if run_cmd(f"id {user}"):
                    print(f"[!] 用户 {user} 已存在，跳过创建。")
                else:
                    # -m 创建家目录, -g 指定组, -s 指定默认 shell
                    if run_cmd(f"useradd -m -g {group} -s /bin/bash {user}"):
                        print(f"[*] 成功创建用户: {user}，所属组: {group}")
                        
                        # 3. 设置密码 (使用 chpasswd 避免密码在 history 中明文显示)
                        set_pwd_cmd = f"echo '{user}:{pwd}' | chpasswd"
                        if run_cmd(set_pwd_cmd):
                            print(f"[*] 成功设置密码: {user}")

    except FileNotFoundError:
        print(f"错误: 找不到文件 {CSV_FILE}")

if __name__ == "__main__":
    main()

#!/bin/bash

# --- 基础配置 ---
GITHUB_USER="bin xiao"
GITHUB_EMAIL="1084217636@qq.com"
MALL_DIR=$(cd $(dirname $0); pwd)

# --- 颜色设置 ---
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

# 1. 初始化 (配置 Git 身份)
init() {
    echo -e "${BLUE}正在配置 Git 信息...${NC}"
    git config --global user.name "$GITHUB_USER"
    git config --global user.email "$GITHUB_EMAIL"
    echo -e "${GREEN}✅ 配置成功: $GITHUB_USER ($GITHUB_EMAIL)${NC}"
}

# 2. 启动服务 (内部处理 sudo)
start() {
    echo -e "${BLUE}正在启动 Docker 环境...${NC}"
    cd "$MALL_DIR" && sudo docker-compose up -d
}

# 3. 停止服务 (内部处理 sudo)
stop() {
    echo -e "${YELLOW}正在停止 Docker 环境...${NC}"
    cd "$MALL_DIR" && sudo docker-compose stop
}

# 4. 同步代码
save() {
    cd "$MALL_DIR"
    
    # 检查变更
    if [ -z "$(git status --porcelain)" ]; then
        echo -e "${YELLOW}没有检测到任何文件改动，无需上传。${NC}"
        return
    fi

    echo -e "${BLUE}检测到代码变更，准备上传...${NC}"
    git add .
    
    # 强制交互：使用 /dev/tty 确保在任何情况下都能接收键盘输入
    echo -n "请输入本次提交的备注信息: "
    read msg < /dev/tty
    
    if [ -z "$msg" ]; then
        msg="update $(date +'%Y-%m-%d %H:%M')"
    fi
    
    git commit -m "$msg"
    git push origin master
    
    if [ $? -eq 0 ]; then
        echo -e "${GREEN}✅ 同 * 步 * 成 * 功 ！${NC}"
    else
        echo -e "${RED}❌ 同步失败，请检查网络或 SSH 配置。${NC}"
    fi
}

case "$1" in
    init) init ;;
    start) start ;;
    stop) stop ;;
    save) save ;;
    *) echo "用法: ./manage.sh [init|start|stop|save]" ;;
esac
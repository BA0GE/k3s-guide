#!/bin/bash
# K3s 自动化安装脚本
# 支持：Ubuntu/CentOS, 国内源加速, Master/Worker 模式

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
NC='\033[0m' # No Color

info() {
    echo -e "${GREEN}[INFO] $1${NC}"
}

error() {
    echo -e "${RED}[ERROR] $1${NC}"
}

# 1. 检查 root 权限
if [ "$EUID" -ne 0 ]; then
  error "请使用 root 权限运行此脚本 (sudo ./install_k3s.sh)"
  exit 1
fi

# 2. 菜单选择
echo "=============================="
echo "   K3s 自动化安装向导"
echo "=============================="
echo "1. 安装 Master 节点 (Server)"
echo "2. 安装 Worker 节点 (Agent)"
echo "3. 卸载 K3s"
read -p "请选择 [1-3]: " choice

case $choice in
    1)
        info "正在通过国内镜像源安装 K3s Master..."
        curl -sfL https://rancher-mirror.rancher.cn/k3s/k3s-install.sh | \
        INSTALL_K3S_MIRROR=cn sh -
        
        info "安装完成！"
        echo "--------------------------------"
        echo "节点 Token (用于 Worker 加入):"
        cat /var/lib/rancher/k3s/server/node-token
        echo "--------------------------------"
        ;;
    2)
        read -p "请输入 Master IP 地址: " master_ip
        read -p "请输入 Node Token: " token
        
        if [ -z "$master_ip" ] || [ -z "$token" ]; then
            error "IP 和 Token 不能为空"
            exit 1
        fi
        
        info "正在加入集群..."
        curl -sfL https://rancher-mirror.rancher.cn/k3s/k3s-install.sh | \
        INSTALL_K3S_MIRROR=cn \
        K3S_URL=https://${master_ip}:6443 \
        K3S_TOKEN=${token} \
        sh -
        
        info "Worker 安装完成！请在 Master 节点执行 'kubectl get nodes' 查看状态。"
        ;;
    3)
        info "正在卸载..."
        if [ -f /usr/local/bin/k3s-uninstall.sh ]; then
            /usr/local/bin/k3s-uninstall.sh
        elif [ -f /usr/local/bin/k3s-agent-uninstall.sh ]; then
            /usr/local/bin/k3s-agent-uninstall.sh
        else
            error "未找到卸载脚本，可能未安装 K3s"
        fi
        ;;
    *)
        error "无效选择"
        exit 1
        ;;
esac

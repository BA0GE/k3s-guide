#!/bin/bash
# K3s 集群健康检查脚本

GREEN='\033[0;32m'
RED='\033[0;31m'
NC='\033[0m'

pass() { echo -e "${GREEN}[PASS] $1${NC}"; }
fail() { echo -e "${RED}[FAIL] $1${NC}"; }

echo "=== 开始 K3s 集群自检 ==="

# 1. 检查节点状态
echo "1. 检查节点状态..."
not_ready=$(kubectl get nodes --no-headers | grep -v "Ready")
if [ -z "$not_ready" ]; then
    pass "所有节点均为 Ready 状态"
else
    fail "发现异常节点:\n$not_ready"
fi

# 2. 检查核心组件
echo "2. 检查核心组件 (kube-system)..."
pods=$(kubectl get pods -n kube-system --no-headers | grep -v "Running" | grep -v "Completed")
if [ -z "$pods" ]; then
    pass "核心组件运行正常"
else
    fail "核心组件异常:\n$pods"
fi

# 3. 功能测试
echo "3. 部署测试应用..."
kubectl create deployment test-nginx --image=nginx:alpine --replicas=1 --dry-run=client -o yaml | kubectl apply -f -
kubectl wait --for=condition=available deployment/test-nginx --timeout=60s

if [ $? -eq 0 ]; then
    pass "测试应用部署成功"
    kubectl delete deployment test-nginx
else
    fail "测试应用部署超时或失败"
fi

echo "=== 自检完成 ==="

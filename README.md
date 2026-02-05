# K3s 全面实战教程

一份系统性的 K3s 集群搭建及服务运行测试教程文档。

## 在线阅读

访问文档网站：[https://USERNAME.github.io/k3s-guide](https://USERNAME.github.io/k3s-guide) (替换为实际地址)

## 本地预览

1. 安装依赖：
   ```bash
   pip install mkdocs-material
   ```

2. 启动服务：
   ```bash
   mkdocs serve
   ```

3. 浏览器访问：`http://localhost:8000`

## 目录概览

- **0. 概念与思路**：K3s 架构解析与应用场景
- **1. K3s 基础部署**：单节点/多节点安装
- **2. 容器镜像管理**：国内源配置与私有仓库
- **3. 工作负载部署**：Pod、Deployment、Service 实战
- **4. 集群网络配置**：网络策略与跨网段组网
- **5. Tailscale 集成**：构建跨地域集群
- **6. 高级配置**：存储、负载均衡、证书、监控日志
- **7. 安全加固**：RBAC、PSP、镜像扫描
- **8. 性能调优**：资源限制与自动扩缩容
- **9. 备份恢复**：Etcd 备份与灾难恢复
- **10. 测试验证**：功能与性能测试

# TaleBook 定制版

基于 [talebook/talebook](https://github.com/talebook/talebook) 的定制分支，新增功能：

## 新增功能

### 1. 推送到阅读(Legado)
在原有设备推送基础上，新增 **阅读App (Legado)** 推送支持（端口 1122）。

### 2. 批量设置私有/公共
管理员 → 图书管理 → 勾选多本书 → 点击「设为私有」/「设为公共」

## 文件说明

| 文件 | 说明 |
|------|------|
| `talebook-legado.patch` | 所有定制代码的 Git 补丁（9个文件，108行） |
| `build-talebook-custom.sh` | 一键构建脚本（含 GitHub 自动备份） |

## 使用方法

```bash
./build-talebook-custom.sh v26.05.19
docker tag talebook-custom:legado talebook/talebook:latest
# Unraid Docker 页面重新部署
```

## 自动备份

- 每次构建后自动推送到 GitHub
- 每天凌晨 3:00 自动同步
- 补丁与上游冲突概率极低

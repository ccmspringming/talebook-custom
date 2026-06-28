# TaleBook 定制版

基于 [talebook/talebook](https://github.com/talebook/talebook) 的定制分支，新增功能：

## 新增功能

### 1. 推送到阅读(Legado)
在原有设备推送（多看、掌阅、文石等）基础上，新增 **阅读App (Legado)** 推送支持。
- 端口：1122
- API：`POST /addLocalBook` (multipart)

### 2. 批量设置私有/公共
管理员 → 图书管理 → 勾选多本书 → 点击「设为私有」/「设为公共」

## 文件说明

| 文件 | 说明 |
|------|------|
| `talebook-legado.patch` | 所有定制代码的 Git 补丁（248行，9个文件） |
| `build-talebook-custom.sh` | 一键构建脚本 |

## 使用方法

```bash
# 首次构建
./build-talebook-custom.sh v26.05.19

# 应用补丁后重启容器
docker tag talebook-custom:legado talebook/talebook:latest
docker stop talebook && docker rm talebook
# 然后在 Unraid Docker 页面重新部署
```

## 更新到上游新版本

```bash
# 改版本号即可
./build-talebook-custom.sh v26.06.xx
```

补丁很小（9个文件，108行新增），与上游冲突概率极低。

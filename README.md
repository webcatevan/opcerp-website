# OPCERP 宣传网站

**OPCERP（OPC ERP）** 产品宣传站：面向小微制造的独立 ERP；**3D 打印制造是主要应用场景之一**。含安装方式与安装包入口，支持 PC / 手机浏览。

线上地址：https://webcatevan.github.io/opcerp-website/

## 本地预览

```bash
cd website
python3 -m http.server 4173
```

打开：http://localhost:4173

- 首页：`/`
- 安装专页：`/install/`
- 安装包文件：`/packages/install/`
- Zip 下载目录：`/packages/downloads/`

## 目录

| 路径 | 说明 |
| --- | --- |
| `index.html` | 宣传首页（ERP 定位 + 3D 打印场景） |
| `install/` | Docker / 桌面安装说明页 |
| `packages/install/` | 从 `opcerp/install` 同步的安装包脚本与说明 |
| `packages/downloads/` | 放置 `package.sh` 生成的 zip，供客户下载 |
| `assets/` | 首屏视觉 |

## 同步安装包

```bash
cd ../opcerp
./install/package.sh
# zip → website/packages/downloads/
# 脚本说明 → website/packages/install/
```

# OPCERP 宣传网站

3D 打印建模 + 制造 ERP 一体化方案落地页，含 **安装方式与安装包**，支持 PC / 手机浏览。

## 本地预览

```bash
cd website
python3 -m http.server 4173
```

打开：http://localhost:4173

- 首页安装区块：`/#install`
- 安装专页：`/install/`
- 安装包文件：`/packages/install/`
- Zip 下载目录：`/packages/downloads/`

## 目录

| 路径 | 说明 |
| --- | --- |
| `index.html` | 宣传首页（含安装入口） |
| `install/` | Docker / 桌面安装说明页 |
| `packages/install/` | 从 `opcerp/install` 同步的安装包脚本与说明 |
| `packages/downloads/` | 放置 `package.sh` 生成的 zip，供客户下载 |
| `assets/` | 首屏视觉 |

## 同步安装包

在 opcerp 仓库执行打包后，会自动拷贝到本站下载目录：

```bash
cd ../opcerp
./install/package.sh
# zip → website/packages/downloads/
# 脚本说明 → website/packages/install/
```

也可手动：

```bash
rsync -a --delete ../opcerp/install/ ./packages/install/
cp ../opcerp/dist/packages/*.zip ./packages/downloads/
```

# 安装包下载目录

将 `opcerp/install/package.sh` 生成的 zip 放到本目录，官网即可提供下载：

- `opcerp-docker-install-YYYYMMDD.zip`
- `opcerp-desktop-YYYYMMDD.zip`

开发机生成示例：

```bash
cd ../opcerp && ./install/package.sh
cp dist/packages/*.zip ../website/packages/downloads/
```

#!/usr/bin/env bash
# 生成客户交付物：Docker 安装包 zip + 桌面安装包 zip
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="${ROOT}/dist/packages"
STAMP="$(date +%Y%m%d)"
mkdir -p "${OUT}"

echo "========================================"
echo " OPCERP 客户安装包打包"
echo "========================================"

STAGE_DOCKER="${OUT}/opcerp-docker-${STAMP}"
rm -rf "${STAGE_DOCKER}"
mkdir -p "${STAGE_DOCKER}"

rsync -a \
  --exclude '.git' \
  --exclude 'node_modules' \
  --exclude '.venv' \
  --exclude 'venv' \
  --exclude 'dist' \
  --exclude '__pycache__' \
  --exclude '.pytest_cache' \
  --exclude '.env' \
  --exclude 'uploads/*' \
  "${ROOT}/" "${STAGE_DOCKER}/"

# 确保脚本可执行
chmod +x "${STAGE_DOCKER}/install/docker/"*.sh 2>/dev/null || true
chmod +x "${STAGE_DOCKER}/install/desktop/"**/*.sh 2>/dev/null || true
chmod +x "${STAGE_DOCKER}/install/package.sh" 2>/dev/null || true

DOCKER_ZIP="${OUT}/opcerp-docker-install-${STAMP}.zip"
rm -f "${DOCKER_ZIP}"
(
  cd "${OUT}"
  zip -qr "$(basename "${DOCKER_ZIP}")" "$(basename "${STAGE_DOCKER}")"
)
echo "Docker 包: ${DOCKER_ZIP}"

# 桌面包复用 desktop/build.sh
chmod +x "${ROOT}/install/desktop/build.sh"
"${ROOT}/install/desktop/build.sh"
DESKTOP_ZIP="$(ls -1t "${ROOT}/dist/desktop"/opcerp-desktop-*.zip 2>/dev/null | head -1 || true)"
if [[ -n "${DESKTOP_ZIP}" ]]; then
  cp "${DESKTOP_ZIP}" "${OUT}/"
  echo "桌面包: ${OUT}/$(basename "${DESKTOP_ZIP}")"
fi

echo ""
echo "交付目录: ${OUT}"
ls -lh "${OUT}"/*.zip 2>/dev/null || true

#!/usr/bin/env bash
# 蔡伦 · PNG 导出:把一张纸(单文件 HTML)用 headless Chrome 截成 PNG。
# 用法: bash tools/export-png.sh <纸.html> [输出.png] [--size WxH]
set -euo pipefail

usage() {
  echo "用法: bash tools/export-png.sh <纸.html> [输出.png] [--size WxH]"
  echo "示例: bash tools/export-png.sh 纸-结论-20260711.html"
  exit 1
}

[ $# -ge 1 ] || usage

INPUT=""
OUTPUT=""
SIZE=""

while [ $# -gt 0 ]; do
  case "$1" in
    --size)
      [ $# -ge 2 ] || { echo "错误: --size 需要参数,如 --size 1080x1440"; exit 1; }
      SIZE="$2"; shift 2 ;;
    --size=*)
      SIZE="${1#--size=}"; shift ;;
    -h|--help) usage ;;
    *)
      if [ -z "$INPUT" ]; then INPUT="$1"
      elif [ -z "$OUTPUT" ]; then OUTPUT="$1"
      else echo "错误: 多余参数 $1"; usage
      fi
      shift ;;
  esac
done

[ -n "$INPUT" ] || usage
[ -f "$INPUT" ] || { echo "错误: 找不到文件 $INPUT"; exit 1; }

# ---- 找 headless Chrome ----
CHROME=""
CANDIDATES=(
  "/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
  "/Applications/Chromium.app/Contents/MacOS/Chromium"
)
for c in "${CANDIDATES[@]}"; do
  [ -x "$c" ] && { CHROME="$c"; break; }
done
if [ -z "$CHROME" ]; then
  for cmd in chromium google-chrome chromium-browser; do
    if command -v "$cmd" >/dev/null 2>&1; then CHROME="$cmd"; break; fi
  done
fi
if [ -z "$CHROME" ]; then
  echo "错误: 没找到 Chrome / Chromium。"
  echo "  macOS:  brew install --cask google-chrome"
  echo "  Linux:  sudo apt install chromium-browser  (或发行版等价命令)"
  exit 1
fi

# ---- 按文件名猜纸型尺寸(--size 可覆盖) ----
if [ -z "$SIZE" ]; then
  base="$(basename "$INPUT")"
  case "$base" in
    *fangzhi*)  SIZE="1080x1440" ;;  # 方纸 3:4
    *qianzhi*)  SIZE="480x1600"  ;;  # 签纸 窄长书签
    *zhaozhi*)  SIZE="1920x1080" ;;  # 招纸 16:9 横版
    *juzhi*)    SIZE="640x1600"  ;;  # 据纸 窄长收据
    *)          SIZE="1080x1440" ;;  # 默认
  esac
fi
W="${SIZE%x*}"
H="${SIZE#*x}"
case "$W$H" in *[!0-9]*) echo "错误: 尺寸格式应为 WxH,如 1080x1440,收到: $SIZE"; exit 1 ;; esac

# ---- 输出路径 ----
if [ -z "$OUTPUT" ]; then
  OUTPUT="${INPUT%.html}.png"
fi

# ---- 绝对路径 ----
ABS_IN="$(cd "$(dirname "$INPUT")" && pwd)/$(basename "$INPUT")"
out_dir="$(cd "$(dirname "$OUTPUT")" && pwd)" || { echo "错误: 输出目录不存在"; exit 1; }
ABS_OUT="$out_dir/$(basename "$OUTPUT")"

"$CHROME" --headless --screenshot="$ABS_OUT" --window-size="$W,$H" \
  --hide-scrollbars --disable-gpu \
  "file://$ABS_IN" >/dev/null 2>&1

[ -s "$ABS_OUT" ] || { echo "错误: 导出失败,PNG 为空"; exit 1; }
echo "已导出: $ABS_OUT (${W}x${H})"

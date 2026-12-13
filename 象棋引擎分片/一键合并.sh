#!/bin/bash
cd "$(dirname "$0")" || exit 1
P1="象棋引擎.zip.001"
P2="象棋引擎.zip.002"
P3="象棋引擎.zip.003"
OUT="象棋引擎_合并.zip"
EXPECT="3c3a53c5d45f13223ca94ffa410f3b97697e2ca37e5cee4c173c6cd06fd71676"

for f in "$P1" "$P2" "$P3"; do
  if [ ! -f "$f" ]; then
    echo "[错误] 缺少分片: $f"
    echo "请把三个分片和本脚本放在同一个文件夹里。"
    exit 1
  fi
done

echo "正在合并三个分片..."
cat "$P1" "$P2" "$P3" > "$OUT"
echo "合并完成: $OUT"

ACTUAL=$(sha256sum "$OUT" | cut -d' ' -f1)
if [ "$ACTUAL" = "$EXPECT" ]; then
  echo "[OK] SHA256 校验通过，合并结果与原始 zip 完全一致。"
else
  echo "[警告] SHA256 不一致: $ACTUAL"
  echo "预期: $EXPECT"
fi

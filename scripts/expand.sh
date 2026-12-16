#!/usr/bin/env bash
# Dùng: make expand <file.cpp>
# Gộp thư viện trong include/ vào file, lưu sang /mnt/d/CppPlace và copy đường dẫn Windows vào clipboard.
TARGET_FILE=$1
if [ -z "$TARGET_FILE" ]; then
	echo "Lỗi: Thiếu tên file. Ví dụ: make expand main.cpp"
	exit 1
fi
if [ ! -f "$TARGET_FILE" ]; then
	echo "Lỗi: Đéo tìm thấy file $TARGET_FILE trong workspace"
	exit 1
fi
base=$(basename "$TARGET_FILE" .cpp)
OUT=/mnt/d/CppPlace/submit_$base.cpp
python3 scripts/expander.py "$TARGET_FILE" --lib include --console > "$OUT"
echo "✓ Expanded code saved to: $OUT"
WIN_PATH=$(wslpath -w "$(realpath "$OUT")")
echo -n "$WIN_PATH" | clip.exe
echo "→ Đã copy đường dẫn tuyệt đối Windows vào clipboard: $WIN_PATH"

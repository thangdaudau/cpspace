#!/usr/bin/env bash
# Dùng: make run <file.cpp|file.py>
TARGET_FILE=$1
if [ -z "$TARGET_FILE" ]; then
	echo "Lỗi: Thiếu tên file. Ví dụ: make run main.cpp hoặc make run script.py"
	exit 1
fi
if [ ! -f "$TARGET_FILE" ]; then
	echo "Lỗi: Đéo tìm thấy file $TARGET_FILE"
	exit 1
fi
ext=${TARGET_FILE##*.}
if [ "$ext" = "cpp" ]; then
	base=$(basename "$TARGET_FILE" .cpp)
	make -s "bin/$base" || exit 1
	echo "Enter input:"
	export ASAN_OPTIONS=detect_leaks=0
	"./bin/$base"
elif [ "$ext" = "py" ]; then
	python3 "$TARGET_FILE" && echo
else
	echo "Lỗi: Đéo hỗ trợ đuôi file này (. $ext)"
	exit 1
fi

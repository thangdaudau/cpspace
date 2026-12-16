#!/usr/bin/env bash
# Dùng: make debug <file.cpp>
TARGET_FILE=$1
if [ -z "$TARGET_FILE" ]; then
	echo "Lỗi: Thiếu tên file. Ví dụ: make debug main.cpp"
	exit 1
fi
if [ ! -f "$TARGET_FILE" ]; then
	echo "Lỗi: Đéo tìm thấy file $TARGET_FILE"
	exit 1
fi
ext=${TARGET_FILE##*.}
if [ "$ext" = "cpp" ]; then
	base=$(basename "$TARGET_FILE" .cpp)
	make -s "bin/debug_$base" || exit 1
	echo "=== AUTOMATIC DEBUG START ==="
	# Sanitizer gặp lỗi thì abort để gdb dừng lại in backtrace.
	# LeakSanitizer không chạy được dưới gdb; stdbuf nạp LD_PRELOAD trước ASan nên tắt kiểm tra thứ tự nạp.
	export ASAN_OPTIONS=abort_on_error=1:detect_leaks=0:verify_asan_link_order=0
	export UBSAN_OPTIONS=abort_on_error=1
	stdbuf -o0 gdb -q -batch \
		-ex "set print thread-events off" \
		-ex "run 2>&1" \
		-ex "thread apply all bt" \
		"./bin/debug_$base" 2>/dev/null
	echo "=== AUTOMATIC DEBUG END ==="
else
	echo "Lỗi: Debug chỉ hỗ trợ file .cpp"
	exit 1
fi

.PHONY: pch clean run debug expand

# include/ đặt là -isystem để cảnh báo không soi vào thư viện (atcoder, debug.hpp)
CXXFLAGS := -std=c++26 -DLOCAL -isystem include -Werror \
	-Wall -Wextra -Wshadow -Wconversion -Wvla -Wformat=2 -Wfloat-equal -Wlogical-op \
	-Wshift-overflow=2 -Wduplicated-cond -Wduplicated-branches -Wnull-dereference \
	-D_GLIBCXX_DEBUG -D_GLIBCXX_DEBUG_PEDANTIC \
	-fsanitize=address,undefined -fno-sanitize-recover=all

pch:
	g++ -O2 $(CXXFLAGS) include/pch.h -o include/pch.h.gch

clean:
	rm -f bin/*
	rm -f *.cpp
	rm -f *.py
	rm -f /mnt/d/CppPlace/*.cpp

run:
	@scripts/run.sh $(word 2, $(MAKECMDGOALS))

debug:
	@scripts/debug.sh $(word 2, $(MAKECMDGOALS))

expand:
	@scripts/expand.sh $(word 2, $(MAKECMDGOALS))

bin/%: %.cpp
	@mkdir -p bin
	@g++ -O2 $(CXXFLAGS) $< -o $@

# Rule build riêng cho Debug (Tắt tối ưu hóa, bật full debug thông tin -g3)
bin/debug_%: %.cpp
	@mkdir -p bin
	@g++ -g3 -O0 $(CXXFLAGS) $< -o $@

ifneq ($(filter run debug expand,$(firstword $(MAKECMDGOALS))),)
  DUMMY_ARGS := $(wordlist 2,$(words $(MAKECMDGOALS)),$(MAKECMDGOALS))
  $(eval $(DUMMY_ARGS):;@:)
  .PHONY: $(DUMMY_ARGS)
endif
# cpspace

Môi trường làm bài lập trình thi đấu (competitive programming) bằng C++ trên WSL và VS Code: build và chạy bằng `make`, bật sẵn các cờ bắt lỗi lúc compile và lúc chạy, có kho snippet thuật toán, và lệnh gộp thư viện thành một file để nộp bài.

## Cấu trúc

| Đường dẫn | Nội dung |
|---|---|
| `Makefile` | Cờ compile (`CXXFLAGS`) và các lệnh `make` |
| `scripts/run.sh`, `debug.sh`, `expand.sh` | Phần thân của `make run`, `make debug`, `make expand` |
| `scripts/expander.py` | Gộp các header `atcoder/...` vào file bài |
| `scripts/submit.ahk` | Script AutoHotkey chạy trên Windows: hộp thoại chọn file mở ra thì tự dán đường dẫn đang có trong clipboard |
| `include/pch.h` | Header biên dịch sẵn (PCH) gồm các thư viện chuẩn hay dùng |
| `include/debug.hpp`, `include/debug` | Macro `debug(...)` in giá trị biến ra stderr |
| `include/atcoder/` | AtCoder Library [1] |
| `.vscode/*.code-snippets` | Snippet thuật toán và cấu trúc dữ liệu |
| `.vscode/settings.json`, `tasks.json` | Cấu hình cph-ng và các task gọi `make` |
| `.clangd` | Cờ cho clangd (gợi ý code, báo lỗi trong editor) |
| `bin/` | Binary build ra |

## Yêu cầu

- WSL, `g++` 15 trở lên (dùng `-std=c++26`), `gdb`, `python3`
- VS Code với extension clangd và cph-ng
- `make expand` ghi ra `/mnt/d/CppPlace/` (ổ D của Windows) và dùng `clip.exe`, `wslpath` có sẵn trong WSL

## Cài đặt

1. Clone repo. Nếu đường dẫn khác `/home/peapea/CppPlace` thì sửa đường dẫn `include` trong `.clangd` và trong `cph-ng.languages.cppCompilerArgs` ở `.vscode/settings.json`.
2. Chạy `make pch` để tạo `include/pch.h.gch`.

## Lệnh

| Lệnh | Việc làm |
|---|---|
| `make run <file.cpp>` | Build vào `bin/<tên>` rồi chạy, đọc input từ bàn phím |
| `make run <file.py>` | Chạy bằng `python3` |
| `make debug <file.cpp>` | Build bản `-O0 -g3` vào `bin/debug_<tên>`, chạy trong `gdb`, gặp lỗi thì in backtrace (chuỗi lời gọi hàm dẫn tới lỗi) |
| `make expand <file.cpp>` | Gộp thư viện vào file, lưu ra `/mnt/d/CppPlace/submit_<tên>.cpp`, copy đường dẫn Windows của file vào clipboard |
| `make pch` | Build lại header biên dịch sẵn |
| `make clean` | Xoá `bin/*`, mọi `*.cpp` và `*.py` ở thư mục gốc, và `/mnt/d/CppPlace/*.cpp` |

VS Code task mặc định của nhóm test (`Make: Run Current File`) gọi `make run` cho file đang mở.

## Cờ compile

`make`, cph-ng và clangd dùng chung một bộ cờ. Mọi cảnh báo thành lỗi (`-Werror`).

- **Cảnh báo:** `-Wall -Wextra -Wshadow -Wconversion -Wvla -Wformat=2 -Wfloat-equal -Wlogical-op -Wshift-overflow=2 -Wduplicated-cond -Wduplicated-branches -Wnull-dereference`. `-Wconversion` chặn phép gán làm mất giá trị, vd `int x = a;` với `a` kiểu `long long`, hay `int n = v.size();` (viết `(int)v.size()`).
- **Kiểm tra lúc chạy:** `_GLIBCXX_DEBUG` và `_GLIBCXX_DEBUG_PEDANTIC` kiểm tra chỉ số và iterator của container STL [2]. `-fsanitize=address,undefined` bắt truy cập ngoài vùng nhớ, dùng bộ nhớ đã giải phóng, tràn số có dấu, dịch bit quá độ rộng. Chương trình dừng ở lỗi đầu tiên và in dòng gây lỗi.
- `include/` được thêm bằng `-isystem` nên cảnh báo không áp lên thư viện.
- `pch.h` tắt LeakSanitizer (dò rò bộ nhớ) qua `__asan_default_options`, nên code `new` mà không `delete` không bị báo lỗi.
- clangd chỉ nhận các cờ cảnh báo mà clang có, thêm `-Wno-sign-conversion` vì `-Wconversion` của clang bao gồm cả cảnh báo đổi dấu.

## IntelliSense

Gợi ý code, nhảy tới định nghĩa và báo lỗi trong editor do clangd đảm nhận, vì nó nhanh hơn IntelliSense của extension C/C++ (Microsoft). `.vscode/settings.json` tắt IntelliSense và gạch lỗi của extension C/C++ (`C_Cpp.intelliSenseEngine`, `C_Cpp.errorSquiggles` đặt `disabled`). clangd lấy cờ từ `.clangd`.

## Template bài

Snippet `CP` tạo khung bài:

```cpp
#ifdef LOCAL
#include <pch.h>
#include <debug>
#else
#include <bits/stdc++.h>
#define debug(...)
#endif

#define peapea main

int peapea() {
  return 0;
}
```

Macro `LOCAL` chỉ được định nghĩa khi build ở máy này, nên trên máy chấm `pch.h` và `debug(...)` biến mất. `make expand` thay mỗi dòng `#include <atcoder/...>` bằng nội dung thư viện và chèn `std::ios::sync_with_stdio(false); std::cin.tie(nullptr);` vào đầu hàm `peapea`.

## Snippet

81 snippet trong `.vscode/`. Gõ prefix ở cột đầu của bảng trong file C++ để chèn.

**Đồ thị**

| Prefix | Nội dung |
|---|---|
| `graph`, `digraph`, `undigraph`, `tree` | Lớp đồ thị cơ sở (danh sách cạnh và danh sách kề), đồ thị có hướng, vô hướng, cây |
| `dijkstra` | Đường đi ngắn nhất, trọng số không âm |
| `shortest_path` | Đường đi ngắn nhất cho trọng số âm (SPFA: Bellman–Ford dùng hàng đợi), phát hiện chu trình âm |
| `johnson` | Đường đi ngắn nhất mọi cặp đỉnh, trọng số âm |
| `eppstein` | K đường đi ngắn nhất |
| `kahn` | Sắp xếp tô pô |
| `tarjan`, `kosaraju` | Thành phần liên thông mạnh |
| `bridges`, `cutpoints` | Cầu, khớp |
| `bcce`, `bccv` | Thành phần song liên thông theo cạnh, theo đỉnh |
| `dominators` | Cây dominator |
| `hierholzer` | Đường đi, chu trình Euler |
| `twosat` | 2-SAT |

**Luồng và ghép cặp**

| Prefix | Nội dung |
|---|---|
| `dinic(VElogV)`, `flow_graph` | Luồng cực đại |
| `mincostflow_helper` | Thêm cạnh chi phí âm vào luồng chi phí nhỏ nhất |
| `kuhn` | Ghép cặp cực đại trên đồ thị hai phía |
| `hungarian` | Bài toán phân công (ghép cặp trọng số nhỏ nhất) |

**Cấu trúc dữ liệu**

| Prefix | Nội dung |
|---|---|
| `dsu` | Disjoint set union |
| `fenwick`, `fenwick2D` | Cây Fenwick một và hai chiều |
| `segment_tree`, `segment_tree(simple)`, `segment_tree(recursion)`, `segment_tree2D` | Cây phân đoạn |
| `persistent_segtree` | Cây phân đoạn lưu mọi phiên bản (persistent) |
| `lichao_tree` | Cây Li Chao (min/max của tập đường thẳng) |
| `sparse_table`, `disjoin_sparse_table` | Truy vấn đoạn không cập nhật |
| `implicit_treap`, `splay` | Cây nhị phân tìm kiếm tự cân bằng |
| `link_cut_tree`, `euler_tour_tree` | Cây động (thêm, cắt cạnh) |
| `deque`, `minmax_queue` | Hàng đợi hai đầu kèm giá trị gộp (vd min, max) của toàn bộ phần tử |
| `trie_dynamic`, `trie_static` | Trie |
| `ordered_set`, `pbds` | Tập có thứ tự hỗ trợ tìm phần tử thứ k (GNU pb_ds) |
| `prefixsum` | Mảng cộng dồn |

**Xâu**

| Prefix | Nội dung |
|---|---|
| `kmp`, `z_function` | Hàm tiền tố, hàm Z |
| `manacher` | Xâu con đối xứng |
| `suffix_array`, `suffix_array_nlogn` | Mảng hậu tố |
| `duval`, `duval_prefixes` | Phân tích Lyndon |
| `dhash` | Hash xâu theo hai modulo |

**Toán**

| Prefix | Nội dung |
|---|---|
| `mint` | Số nguyên modulo |
| `binomial_coeff` | Tổ hợp chập k |
| `sieve` | Sàng nguyên tố |
| `prime`, `factorizer` | Kiểm tra nguyên tố Miller–Rabin, phân tích thừa số Pollard–Brent rho |
| `garner` | Khôi phục số từ các phần dư (định lý số dư Trung Hoa) |
| `FFT`, `ntt`, `Extreme_NTT` | Nhân đa thức |
| `polynomial` | Các phép toán trên đa thức |
| `linear_programming`, `linear_programming (short form)` | Quy hoạch tuyến tính (simplex hai pha) |

**Hình học**

| Prefix | Nội dung |
|---|---|
| `point2D`, `point3D` | Điểm, vector 2D và 3D |
| `convex_hull`, `convex_hull(3D)` | Bao lồi 2D và 3D |

**Tiện ích**

| Prefix | Nội dung |
|---|---|
| `CP`, `me`, `kactl` | Khung bài, namespace riêng, namespace kèm macro kiểu KACTL |
| `debug` | Nội dung `debug.hpp` để dán vào file |
| `all`, `rall` | `x.begin(), x.end()` và `x.rbegin(), x.rend()` |
| `ranked` | Nén toạ độ |
| `splitmix64_hash` | Hàm băm cho `unordered_map` chống test phá bảng băm |
| `rng`, `read_file`, `gcc_optimize`, `binary_search` | Sinh số ngẫu nhiên, đọc input từ file, `#pragma` tối ưu, tìm kiếm nhị phân |

## Tham khảo

[1] AtCoder Library, https://github.com/atcoder/ac-library (giấy phép CC0, kèm trong `include/atcoder/LICENSE`)

[2] libstdc++ Debug Mode, https://gcc.gnu.org/onlinedocs/libstdc++/manual/debug_mode_using.html

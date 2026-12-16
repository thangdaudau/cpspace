#ifndef PCH_H
#define PCH_H

// ============================================================================
// C HEADERS (Xuất hiện trước ở đầu file stdc++.h)
// ============================================================================
#include <cassert>
#include <cctype>
#include <cstdint>
#include <cmath>
#include <cstdio>
#include <cstring>

// ============================================================================
// C++ CORE & REQUISITES (C++98 -> C++17)
// ============================================================================
#include <algorithm>
#include <bitset>
#include <iterator>
#include <limits>
#include <memory>
#include <numeric>
#include <utility>
#include <array>
#include <tuple>
#include <type_traits>
#include <complex>

// ============================================================================
// C++20 -> C++23 REQUISITES
// ============================================================================
#include <concepts>
#include <ranges>
#include <span>
#include <functional>

// ============================================================================
// C++ HOSTED CONTAINERS, I/O & STRINGS
// ============================================================================
#include <deque>
#include <iomanip>
#include <iostream>
#include <map>
#include <queue>
#include <set>
#include <stack>
#include <string>
#include <vector>
#include <chrono>
#include <random>
#include <unordered_map>
#include <unordered_set>
#include <print>        // Nằm gần cuối thuộc nhóm C++ > 202002L (C++23)

#ifdef LOCAL
// ASan gọi hàm này lúc khởi động lấy cấu hình mặc định: tắt LeakSanitizer
// để code new mà không delete không bị báo lỗi, kể cả khi chạy qua cph-ng.
extern "C" const char* __asan_default_options() { return "detect_leaks=0"; }
#endif

#endif // PCH_H
#ifndef DEBUG_HPP
#define DEBUG_HPP

#include <algorithm>
#include <iostream>
#include <string>
#include <ranges>
#include <vector>
#include <stack>
#include <queue>

template<int Mod> class Modint;
#include <atcoder/modint>

namespace me {
using std::to_string;

template<typename A, typename B>
std::string to_string(std::pair<A, B> p);

template<typename... Args>
std::string to_string(std::tuple<Args...> t);

template<typename T> requires std::ranges::range<T>
std::string to_string(T&& s);

template<typename T>
std::string to_string(std::stack<T> s);

template<typename T>
std::string to_string(std::queue<T> q);

template<typename T, typename U>
std::string to_string(std::priority_queue<T, std::vector<T>, U> q);


inline std::string to_string(__int128_t a) {
    if (a == 0) {
        return "0";
    }
    std::string res;
    while (a > 0) {
        res += a % 10 + '0';
        a /= 10;
    }
    std::ranges::reverse(res);
    return res;
}

inline std::string to_string(char c) {
    return std::string(1, c);
}

template<int M>
inline std::string to_string(Modint<M> number) {
    return to_string(number.val());
}

template<int m>
inline std::string to_string(atcoder::static_modint<m> number) {
    return to_string(number.val());
}

template<int id>
inline std::string to_string(atcoder::dynamic_modint<id> number) {
    return to_string(number.val());
}

inline std::string to_string(std::string s) {
    return '"' + s + '"';
}

inline std::string to_string(const char* c) {
    return to_string((std::string)c);
}

inline std::string to_string(std::vector<bool>::reference b) {
    return b ? "true" : "false";
}

inline std::string to_string(bool b) {
    return b ? "true" : "false";
}

template<typename T>
inline std::string to_string(std::complex<T> c) {
    return "(" + to_string(c.real()) + ", " + to_string(c.imag()) + ")";
}

template<typename A, typename B>
inline std::string to_string(std::pair<A, B> p) {
    return '(' + to_string(p.first) + ", " + to_string(p.second) + ')';
}

template <typename T, size_t N>
struct __Tuple {
    static std::string to_string_tuple(T t) {
        return __Tuple<T, N - 1>::to_string_tuple(t) + ", " + to_string(std::get<N - 1>(t));
    }
};

template <typename T>
struct __Tuple<T, 1> {
    static std::string to_string_tuple(T t) { return to_string(std::get<0>(t)); }
};

template <typename... Args>
inline std::string to_string(std::tuple<Args...> t) {
    return "(" + __Tuple<decltype(t), sizeof...(Args)>::to_string_tuple(t) + ")";
}

template<typename T> requires std::ranges::range<T>
inline std::string to_string(T&& s) {
    std::string res = "{";
    for (bool f = true; auto&& e : s) {
        if(!f)
            res += ", ";
        res += to_string(e);
        f = 0;
    }
    return res + "}";
}

template<typename T>
inline std::string to_string(std::stack<T> s) {
    std::vector<T> a;
    while (!s.empty()) {
        a.push_back(s.top());
        s.pop();
    }
    std::reverse(a.begin(), a.end());
    return to_string(a);
}

template<typename T>
inline std::string to_string(std::queue<T> q) {
    std::vector<T> a;
    while (!q.empty()) {
        a.push_back(q.front());
        q.pop();
    }
    return to_string(a);
}

template<typename T, typename U>
inline std::string to_string(std::priority_queue<T, std::vector<T>, U> q) {
    std::vector<T> a;
    while (!q.empty()) {
        a.push_back(q.top());
        q.pop();
    }
    return to_string(a);
}

inline void debug_out() {
    std::cerr << "\n";
}

template<typename Head, typename... Tail>
void debug_out(Head&& h, Tail&&... t) {
    std::cerr << to_string(std::forward<Head>(h)) << " ";
    debug_out(std::forward<Tail>(t)...);
}
    
} // namespace me
#ifdef LOCAL
#define debug(...) std::cerr << "[" << #__VA_ARGS__ << "]: ", me::debug_out(__VA_ARGS__)
#else
#define debug(...) 0xffffffff
#endif

#endif // DEBUG_HPP
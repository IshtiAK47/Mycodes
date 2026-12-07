#include <bits/stdc++.h>
using namespace std;

class Solution {
public:
  bool wordPattern(string p, string s) {
    stringstream ss(s);
    unordered_map<char, string> m;
    unordered_map<string, char> r;
    string w;

    for (char c : p) {
      if (!(ss >> w))
        return false;
      if ((m.count(c) && m[c] != w) || (r.count(w) && r[w] != c))
        return false;
      m[c] = w;
      r[w] = c;
    }
    return !(ss >> w);
  }
};
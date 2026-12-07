#include <bits/stdc++.h>
using namespace std;

int main() {
  int n, ans = 0;
  cin >> n;

  vector<pair<int, int>> v(n);
  for (auto &[h, a] : v)
    cin >> h >> a;

  for (int i = 0; i < n; i++)
    for (int j = 0; j < n; j++)
      if (i != j && v[i].first == v[j].second)
        ans++;

  cout << ans;
}
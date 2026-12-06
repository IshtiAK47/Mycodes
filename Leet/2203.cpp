#include <bits/stdc++.h>
using namespace std;

int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    int t;
    cin >> t;
    while (t--) {
        int n, m, d;
        cin >> n >> m >> d;

        int h = d / m + 1;                 // max height per tower
        int towers = (n + h - 1) / h;      // ceil(n / h)

        cout << towers << "\n";
    }
}
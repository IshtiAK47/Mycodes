#include <bits/stdc++.h>
using namespace std;

void sol()
{
    int n;
    string s;
    cin >> n >> s;

    int ans = 0;

    while (ans < n && s[ans] == s[0])
        ans++;

    cout << ans << "\n";
}

int main()
{
    int x;
    cin >> x;

    while (x--)
        sol();

    return 0;
}

#include <bits/stdc++.h>
using namespace std;

void sold()
{
    long long x, k;
    cin >> x >> k;

    long long o = (k + 1) / 2;
    long long e = k / 2;

    long long mn = o + 2 * e;
    long long mx = 3 * o + 2 * e;

    cout << (x >= mn && x <= mx ? "YES\n" : "NO\n");
}

int main()
{
    int p;
    cin >> p;

    while (p--)
        sold();

    return 0;
}

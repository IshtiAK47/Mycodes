#include <bits/stdc++.h>
using namespace std;

int main()
{
    int t, n;
    cin >> t;
    while (t--)
    {
        cin >> n;
        if (n < 4)
        {
            cout << -1 << '\n';
            continue;
        }
        cout << "4 3 2 1";
        for (int i = 5; i <= n; i++) cout << " " << i;
        cout << '\n';
    }
}

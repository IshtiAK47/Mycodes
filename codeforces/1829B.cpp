#include <iostream>
#include <algorithm>

using namespace std;

void solve()
{
    int n;
    cin >> n;

    int c = 0, b = 0;
    for (int i = 0; i < n; ++i)
    {
        int x;
        cin >> x;
        if (x == 0)
        {
            ++c;
            b = max(b, c);
        }
        else
        {
            c = 0;
        }
    }

    cout << b << '\n';
}

int main()
{
    int t;
    cin >> t;
    while (t--)
    {
        solve();
    }

    return 0;
}

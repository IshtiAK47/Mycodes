
#include <bits/stdc++.h>
using namespace std;

int main()
{
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    int t;
    cin >> t;

    while (t--)
    {
        int n, m;
        cin >> n >> m;

        string p, q;
        cin >> p >> q;

        int freq[26] = {};

        for (char c : p)
            freq[c - 'a']++;

        for (char c : q)
            freq[c - 'a']--;

        bool ok = true;

        for (int i = 0; i < 26; i++)
        {
            int expected = (i == 18 || i == 8 || i == 23) ? 1 : 0;

            if (freq[i] != expected)
            {
                ok = false;
                break;
            }
        }

        cout << (ok ? "YES" : "NO") << '\n';
    }

    return 0;
}

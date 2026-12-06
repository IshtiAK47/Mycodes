#include <bits/stdc++.h>
using namespace std;

int main()
{
    int t;
    cin >> t;

    while(t--)
    {
        string s;
        cin >> s;

        if(s == "Yes" || s == "YEs" || s == "YES" || s == "yeS" || s == "yES" || s == "yEs" || s == "yes" || s== "YeS")
            cout << "YES\n";
        else
            cout << "NO\n";
    }
}

#include <iostream>
#include <string>

using namespace std;

int main()
{
    int n;
    if (!(cin >> n)) return 0;

    string p,c;
    cin >> p;
    int groups = 1;

    for (int i = 1; i < n; ++i)
    {
        cin >> c;
        if (c != p)
        {
            groups++;
            p = c;
        }
    }

    cout << groups << "\n";
    return 0;
}

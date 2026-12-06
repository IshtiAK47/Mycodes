#include <iostream>

using namespace std;

void calc()
{
    int h, m;
        cin >> h >> m;
        int mp = h * 60 + m;
        cout << (1440 - mp) << '\n';
}

int main()
{
    int t;
    cin >> t;
    while (t--)
    {
        calc();
    }

    return 0;
}

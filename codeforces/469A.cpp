#include <iostream>
#include <set>

using namespace std;

int main()
{
    int n;
    cin >> n;

    set<int> pl;
    int p, q, level;

    cin >> p;
    for (int i = 0; i < p; ++i)
    {
        cin >> level;
        pl.insert(level);
    }

    cin >> q;
    for (int i = 0; i < q; ++i)
    {
        cin >> level;
        pl.insert(level);
    }

    if ((int)pl.size() == n)
    {
        cout << "I become the guy.\n";
    }
    else
    {
        cout << "Oh, my keyboard!\n";
    }

    return 0;
}

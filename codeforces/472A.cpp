#include <iostream>

using namespace std;

int main()
{
    int n;
    if (cin >> n)
    {
        if (n % 2 == 0)
        {
            cout << 4 << " " << n - 4 << "\n";
        }
        else
        {
            cout << 9 << " " << n - 9 << "\n";
        }
    }
    return 0;
}

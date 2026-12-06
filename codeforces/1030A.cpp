#include <iostream>

using namespace std;

void win()
{
    int n;
        cin >> n;
        if (n % 3 == 0)
        {
            cout << "Second\n";
        }
        else
        {
            cout << "First\n";
        }
}

int main()
{
    int t;
    cin >> t;
    while (t--)
    {
        win();
    }

    return 0;
}

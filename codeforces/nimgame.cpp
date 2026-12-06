#include <iostream>
using namespace std;

int check(int n)
{
    if (n <= 3)
        return 1;

    if (n % 4 == 0)
        return 0;

    return 1;
}

int main()
{
    int t;
    cin >> t;

    if (check(t))
        cout << "true";
    else
        cout << "false";

    return 0;
}

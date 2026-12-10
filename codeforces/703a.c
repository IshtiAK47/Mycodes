#include <bits/stdc++.h>
using namespace std;

int main()
{
    int n, m = 0, c = 0, a, b;
    cin >> n;
    while (n--)
    {
        cin >> a >> b;
        if (a > b) m++;
        else if (a < b) c++;
    }
    cout << (m > c ? "Mishka" : c > m ? "Chris" : "Friendship is magic!^^");
}

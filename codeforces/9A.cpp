#include <iostream>
#include <algorithm>
#include <numeric>

using namespace std;

int main()
{

    int y, w;
    cin >> y >> w;

    int num = 6 - max(y, w) + 1;
    int den = 6;
    int g = gcd(num, den);

    cout << (num / g) << "/" << (den / g) << "\n";
    return 0;
}

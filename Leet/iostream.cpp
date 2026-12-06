#include <iostream>
using namespace std;

bool isPalindrome(int x)
{
    if (x < 0)
        return false;
    int reversed = 0;
    int original = x;
    while (x > 0)
    {
        reversed = reversed * 10 + (x % 10);
        x = x / 10;
    }
    return original == reversed;
}

int main()
{
    int x;
    cin >> x;
    if(isPalindrome(x)==1 && isPalindrome(x)>0)
    {
        cout<<"true";
    }
    else
    {
        cout<<"false";
    }
    return 0;
}

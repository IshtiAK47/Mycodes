#include<iostream>
using namespace std;

int main()
{
    int w;
    cin>>w;
    if(w<=100 && w>=0)
    {
        if(w%2==0)
        {
            if(((w/2)%2)==0)
            {
                if((((w/2)/2)%2)==0)
                {
                    cout << "Yes" << endl;
                }
                else
                {
                    cout << "No" << endl;
                }
            }
        }
        else cout<<"No";
    }
    else cout<<"No";
}

#include<iostream>
using namespace std;
void med()
{
    int x,y,z;
    cin>>x>>y>>z;
    if((x>y&&x<z)||(x<y&&x>z))
    {
        cout<<x<<"\n";
    }
    else if((y<x&&y>z)||(y>x&&y<z))
    {
        cout<<y<<"\n";
    }
    else if((z>x&&z<y)||(z<x&&z>y))
            {
                cout<<z<<"\n";
            }
}
int main()
{
    int n;
    cin>>n;
    while(n--)
    {
        med();
    }
}

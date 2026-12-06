#include<iostream>
using namespace std;
void insertionsort(int arr[],int n)
{
    int i=0,key;
    for(i=1;i<n;i++)
    {
            key=arr[i];
            int j;
    for(j=i-1;j>=0&&arr[j]>key;j--)
    {
        arr[j+1]=arr[j];
    }
        arr[j+1]=key;
    }
}
void print(int arr[],int a)
{
    int i;
    for(i=0;i<a;i++)
    {
        cout<<arr[i]<<" ";
    }
}
int main()
{
    int m,i;
    cout<<"Enter size of array: ";
    cin>>m;
    cout<<"Enter elements of array: ";
    int a[m];
    for(i=0;i<m;i++)
    {
        cin>>a[i];
    }
    insertionsort(a,m);
    print(a,m);
}



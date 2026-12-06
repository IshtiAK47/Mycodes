#include<iostream>
using namespace std;
void bubblesort(int arr[],int n)
{
    int i,j;
    for(i=0;i<n-1;i++)
    {
        for(j=0;j<n-i-1;j++)
    {
        if(arr[j]>arr[j+1])
        {
            swap(arr[j],arr[j+1]);
        }
    }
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
    bubblesort(a,m);
    print(a,m);
}

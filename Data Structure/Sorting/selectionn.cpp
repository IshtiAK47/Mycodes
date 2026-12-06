#include<iostream>
using namespace std;
void selectionsort(int arr[],int n)
{
    int i=0,j=0,minIndex;
    for(i=0;i<n-1;i++)

    {
        minIndex=i;
        for(j=i+1;j<n;j++)
        {
            if(arr[j]<arr[minIndex])
            {
                minIndex=j;


            }
        }
        swap(arr[i],arr[minIndex]);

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
    selectionsort(a,m);
    print(a,m);
}


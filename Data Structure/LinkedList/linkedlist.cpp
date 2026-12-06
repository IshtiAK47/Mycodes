#include<iostream>
using namespace std;
struct Node
{
    int data;
    struct Node *next;
};
void plist(struct Node *head)
{
    while(head)
    {
        cout<<head->data<<"\n";
        head=head->next;
    }

}
Node* i1(struct Node *head,int value)
{
    Node* newNode=new Node{value,head};
    return newNode;
}
int main()
{
    struct Node *head;
    head=(struct Node*)malloc(sizeof(struct Node));
    head->data=55;
    head->next=NULL;
    plist(head);
    head=i1(head,53);
    plist(head);
}

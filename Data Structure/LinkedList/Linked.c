#include<stdio.h>
#include<stdlib.h>

struct Node
{
    int data;
    struct Node *next;
};
void Travarse(struct Node *ptr)
{
    while(ptr!=NULL)
    {
        printf("%d\n",ptr->data);
        ptr=ptr->next;
    }
}
struct Node * i1(struct Node *head,int data)
{
    struct Node *ptr=(struct Node*)malloc(sizeof(struct Node));
    ptr->next=head;
    ptr->data=data;
    return ptr;
};
int main()
{
    struct Node *head;
    head=(struct Node*)malloc(sizeof(struct Node));
    head->data=5;
    head->next=NULL;
    Travarse(head);
    i1(head,7);
    Travarse(head);
}

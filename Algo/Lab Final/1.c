#include<iostream>
#include<vector>
#include<queue>

using namespace stf;

void bfs(int start,int n,const vector<int>& adj)
{
    vector<bool> visited(n+1,false);
    queue<int> q;

    visited[start]=true;
    q.push(start);

    cout<<"bfs traversel: ";
    while(!q.empty)
    {
        int u=q.front();
        q.pop();
        cout<<u<<" ";
        for(int v:adj[u])
        {
            if(1visited[v])
            {
                visited[v]=true;
                q.push(v);
            }
        }
    }
    cout<<endl;
}

int main()
{
    int n,m;
    cout<<"Enter number of Nodes and Edges";
    cin>>n>>m;
    vector<vector<int>>adj(n+1);
    cout<<"ENter U V"<<endl;
    for(int i=0;i<m;i++)
    {
        int u,v;
        cin>>u>>v;
        adj[u].push_back[v];
        adj[v].push_back[u];
    }
    int st;
    cout<<"Enter Start";
    cin>>st;
    bfs(st);
}




import java.util.LinkedList;
import java.util.Queue;
import java.util.Scanner;

class bfs
{
    int n,col[], prev[], dis[],g[][];
    
    Queue <Integer> q;
    
    bfs(int g[][],int n)
    {
        this.q = new LinkedList <>();
        this.n=n;
        col = new int[n];
        prev= new int[n];
        dis=new int[n];
        this.g = g; 
        
        
    }
    
    void bfstraverse(int s)
    {
        for( int i=0;i<n;i++)
        {
            col[i]=0;
            prev[i]=-1;
            dis[i]=999;
        }
        
        q.add(s);
        col[s] = 1;
        dis[s]=0;
        
        while(!q.isEmpty())
        {
           int u= q.remove();
           
           for (int v=0;v<n;v++)
           {
               if(g[u][v]==1 && col[v]==0)
               {
                   q.add(v);
                   col[v]=1;
                   prev[v]=u;
                   dis[v]=dis[u]+1;
                   
               }
           }
           col[u]=2;
           System.out.print(u+"  ");
        }
    }
    
    
}

public class Bfs {
   
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.println("Enter the number oof nodes: ");
        int n = sc.nextInt();
        System.out.println("Enter the graph: ");
        int g[][] = new int[n][n];
        for(int u=0;u<n;u++)
        {
            for(int v=0; v<n; v++)
            {
                g[u][v]=sc.nextInt();
            }
        }
        
        bfs b= new bfs(g,n);
        b.bfstraverse(0);
        
        
        
    }
}

import java.util.LinkedList;
import java.util.Queue;
import java.util.Scanner;

class BFS {
    int n, p[], w[], t[], g[][];
    Queue<Integer> q;

    BFS(int g[][], int n) {
        this.q = new LinkedList<>();
        this.n = n;
        p = new int[n];
        w = new int[n];
        t = new int[n];
        this.g = g;
    }

    void bfsTraverse(int s) {
        for (int i = 0; i < n; i++) {
            p[i] = -1;
            w[i] = 999;
            t[i] = 1;
        }

        q.add(s);
        p[s] = 1;
        w[s] = 0;

        while (!q.isEmpty()) {
            int u = q.remove();

            for (int v = 0; v < n; v++) {
                if (g[u][v] == 1 && p[v] == 0) {
                    q.add(v);
                    p[v] = 1;
                    w[v] = w[u] + 1;
                }
            }
        }
    }
}

public class MST {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        System.out.println("Enter the number of nodes: ");
        int n = sc.nextInt();
        System.out.println("Enter the graph: ");
        int g[][] = new int[n][n];
        for (int u = 0; u < n; u++) {
            for (int v = 0; v < n; v++) {
                g[u][v] = sc.nextInt();
            }
        }
        sc.close();

        BFS b = new BFS(g, n);
        b.bfsTraverse(0);
    }
}
import java.util.*;

class M {
    public static void main(String[] args) {
        Scanner sc = new Scanner(System.in);
        int n = sc.nextInt();
        int[][] g = new int[n][n];

        for (int i = 0; i < n; i++) {
            for (int j = 0; j < n; j++) {
                g[i][j] = sc.nextInt();
            }
        }
        sc.close();

        int sum = 0;
        int[] key = new int[n];

        for (int i = 0; i < n; i++) {
            key[i] = Integer.MAX_VALUE;
        }
        key[0] = 0;

        for (int i = 0; i < n; i++) {
            int u = -1;
            for (int j = 0; j < n; j++) {
                if (key[j] != -1 && (u == -1 || key[j] < key[u])) {
                    u = j;
                }
            }

            sum += key[u];
            key[u] = -1;

            for (int v = 0; v < n; v++) {
                if (g[u][v] != 0 && key[v] != -1 && g[u][v] < key[v]) {
                    key[v] = g[u][v];
                }
            }
        }

        System.out.println(sum);
    }
}
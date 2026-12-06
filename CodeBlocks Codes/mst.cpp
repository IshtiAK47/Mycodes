#include <iostream>
using namespace std;

int main() {
    int n;
    cin >> n;
    int g[n][n];

    for (int i = 0; i < n; i++) {
        for (int j = 0; j < n; j++) {
            cin >> g[i][j];
        }
    }

    int w[n];
    w[0]=0;
    bool visited[n];
    int sum = 0;


    for (int i = 1; i < n; i++) {
        w[i] = 999;
        visited[i] = false;
    }


    for (int count = 0; count < n; count++) {
        int u = -1;


        for (int i = 0; i < n; i++) {
            if (!visited[i] && (u == -1 || w[i] < w[u])) {
                u = i;
            }
        }

        visited[u] = true;
        sum += w[u];


        for (int v = 0; v < n; v++) {
            if (g[u][v] != 0 && !visited[v] && g[u][v] < w[v]) {
                w[v] = g[u][v];
            }
        }
    }

    cout << sum << endl;
    return 0;
}

function primMST() {
    const readline = require('readline');
    const rl = readline.createInterface({
        input: process.stdin,
        output: process.stdout
    });

    let n;
    let graph = [];
    let lineCount = 0;

    rl.on('line', (line) => {
        if (lineCount === 0) {
            n = parseInt(line);
            lineCount++;
        } else {
            const row = line.trim().split(' ').map(Number);
            graph.push(row);
            if (graph.length === n) {
                rl.close();
                findMST();
            }
        }
    });

    function findMST() {
        let totalWeight = 0;
        const minEdge = new Array(n).fill(Infinity);
        const inMST = new Array(n).fill(false);
        
        minEdge[0] = 0;

        for (let i = 0; i < n; i++) {
            let u = -1;
            for (let j = 0; j < n; j++) {
                if (!inMST[j] && (u === -1 || minEdge[j] < minEdge[u])) {
                    u = j;
                }
            }

            inMST[u] = true;
            totalWeight += minEdge[u];

            for (let v = 0; v < n; v++) {
                if (graph[u][v] !== 0 && !inMST[v] && graph[u][v] < minEdge[v]) {
                    minEdge[v] = graph[u][v];
                }
            }
        }

        console.log(totalWeight);
    }
}

primMST();
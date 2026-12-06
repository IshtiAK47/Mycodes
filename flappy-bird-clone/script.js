const canvas = document.getElementById("gameCanvas");
const ctx = canvas.getContext("2d");

canvas.width = 320;
canvas.height = 480;

let birdY = 200;
let birdVelocity = 0;
const gravity = 0.5;
const flapStrength = -8;

let pipes = [];
let frame = 0;
let score = 0;
let gameState = "start"; // "start", "playing", "gameover"

function flap() {
  if (gameState === "start") {
    gameState = "playing";
  } else if (gameState === "playing") {
    birdVelocity = flapStrength;
  } else if (gameState === "gameover") {
    resetGame();
  }
}

document.addEventListener("keydown", (e) => {
  if (e.code === "Space") flap();
});
canvas.addEventListener("mousedown", flap);
canvas.addEventListener("touchstart", flap);

function drawBird() {
  birdVelocity += gravity;
  birdY += birdVelocity;

  ctx.fillStyle = "yellow";
  ctx.beginPath();
  ctx.arc(50, birdY, 15, 0, Math.PI * 2);
  ctx.fill();
}

function drawPipes() {
  if (frame % 90 === 0) {
    const topHeight = Math.floor(Math.random() * 200) + 50;
    pipes.push({
      x: canvas.width,
      top: topHeight,
      gap: 100,
    });
  }

  for (let i = 0; i < pipes.length; i++) {
    let pipe = pipes[i];
    pipe.x -= 2;

    ctx.fillStyle = "green";
    ctx.fillRect(pipe.x, 0, 40, pipe.top);
    ctx.fillRect(pipe.x, pipe.top + pipe.gap, 40, canvas.height);

    // Collision
    if (
      50 + 15 > pipe.x &&
      50 - 15 < pipe.x + 40 &&
      (birdY - 15 < pipe.top || birdY + 15 > pipe.top + pipe.gap)
    ) {
      gameState = "gameover";
    }

    if (pipe.x + 40 === 50) score++;
  }

  pipes = pipes.filter((pipe) => pipe.x + 40 > 0);
}

function drawScore() {
  ctx.fillStyle = "#000";
  ctx.font = "20px Arial";
  ctx.fillText(`Score: ${score}`, 10, 25);
}

function drawStartScreen() {
  ctx.fillStyle = "#000";
  ctx.font = "30px Arial";
  ctx.textAlign = "center";
  ctx.fillText("Flappy Bird", canvas.width / 2, 150);
  ctx.font = "20px Arial";
  ctx.fillText("Touch or Click to Start", canvas.width / 2, 200);
}

function drawGameOver() {
  ctx.fillStyle = "rgba(0,0,0,0.6)";
  ctx.fillRect(0, 0, canvas.width, canvas.height);

  ctx.fillStyle = "#fff";
  ctx.font = "28px Arial";
  ctx.textAlign = "center";
  ctx.fillText("Game Over!", canvas.width / 2, 180);
  ctx.font = "22px Arial";
  ctx.fillText("Score: " + score, canvas.width / 2, 220);
  ctx.font = "18px Arial";
  ctx.fillText("Tap to Restart", canvas.width / 2, 260);
}

function resetGame() {
  birdY = 200;
  birdVelocity = 0;
  pipes = [];
  score = 0;
  frame = 0;
  gameState = "start";
}

function gameLoop() {
  ctx.clearRect(0, 0, canvas.width, canvas.height);

  if (gameState === "start") {
    drawBird();
    drawStartScreen();
  } else if (gameState === "playing") {
    drawBird();
    drawPipes();
    drawScore();

    if (birdY + 15 > canvas.height || birdY - 15 < 0) {
      gameState = "gameover";
    }

    frame++;
  } else if (gameState === "gameover") {
    drawBird();
    drawPipes();
    drawGameOver();
  }

  requestAnimationFrame(gameLoop);
}

gameLoop();

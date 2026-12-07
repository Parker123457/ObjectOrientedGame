// tracks the backgound stars
ArrayList<Star> stars;
// tracks player
Player player;
// tracks active asteroids
ArrayList<Asteroid> asteroids;
// tracks game state to see if it is over
boolean gameOver = false;
// tracks score and gives target points to win game
int score = 0;
int points = 20;
// planet that appears once score = points
Planet planet;

void setup() {
  // sets canvas size, generates 50 background stars, and initializes player and asteroid arraylist, and planet
  size(400, 400);
  stars = new ArrayList<Star>();
  for(int i = 0; i < 50; i++) {
    stars.add(new Star());
  }
  player = new Player();
  
  asteroids = new ArrayList<Asteroid>();
  
  planet = new Planet();
}

void draw() {
  // renders background stars and player (freezes the player when game is over)
  background(0);
  for(int i = 0; i < 50; i++) {
   stars.get(i).display(); 
  }
  player.display();
  if(gameOver == false) {
  player.update();
  }
  // loops backward through asteroids so removing off screen asteroids will not skip indexes
  // updates active asteroids and triggers game over if one collides with the player
  for(int i = asteroids.size() - 1; i >= 0; i--) {
    Asteroid a = asteroids.get(i);
    a.display();
    if(gameOver == false) {
    a.update();
    if(a.checkCollision(player) && score < points) {
      gameOver = true;
    }
    if(a.isOffScreen()) {
      if(a.isOffScreen() && gameOver == false && score < points) {
        score++;
      }
      asteroids.remove(i);
    }
    }
  }
  // keeps spawning new asteroids only while the game is active
  asteroidTimer();
  // displays the current score in the top left
  fill(255);
  text("Score " + score, 15, 25);
  // displays and moves the planet once the score is equal to the points goal
  if(score >= points) {
     planet.update();
     planet.display();
   }
}

void keyPressed() {
  // starts the game and lifts the sprite when spacebar is pressed (unless the game is over)
  if(key == ' ' && gameOver == false) {
    player.spaceBarHeld = true;
    player.gameStarted = true;
  }
}

void keyReleased() {
  // stops going up when spacebar is released so the sprite starts falling
  if(key == ' ') {
    player.spaceBarHeld = false;
  }
}

void asteroidTimer() {
  // uses framecount modulo 120 to spawn a wave of 3 meteors every couple seconds after the game has started
  if(player.gameStarted && frameCount % 120 == 0 && gameOver == false && score < points) {
    for(int i = 0; i < 3; i++) {
    asteroids.add(new Asteroid());
    }
  }
}

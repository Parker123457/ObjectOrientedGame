// manages the player sprites position, movement, and visual state
class Player {
  // variables to track position, sprite images, and input states for player
  float x;
  float y;
  PImage stand;
  PImage jump;
  PImage fall;
  PImage current;
  boolean spaceBarHeld = false;
  boolean gameStarted = false;
  
  Player() {
    // initializes the player on the left side and preloads all three sprite poses
    x = 100;
    y = height/2;
    stand = loadImage("alienPink_stand.png");
    jump = loadImage("alienPink_jump.png");
    fall = loadImage("alienPink_hurt.png");
    current = stand;
  }
  
  void display() {
    // draws the active sprite centered at its current cordinates
    imageMode(CENTER);
    image(current, x, y);
  }
  
  void update() {
    // prevents the sprite from falling before the game had begun
    if(gameStarted == true) {
    //  moves sprite up and changes to a jumping pose when the spacebar is held
    if(spaceBarHeld == true) {
      y = y - 2;
      current = jump;
    }
    // moves sprite down and changes to a falling pose when spacebar is released
    else {
      y = y +2;
      current = fall;
    }
    }
    // keeps the sprite from leaving the screen
      y = constrain(y, 40, height - 40);
  }
}

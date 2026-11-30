class Player {
  float x;
  float y;
  PImage stand;
  PImage jump;
  PImage fall;
  PImage current;
  boolean spaceBarHeld = false;
  boolean gameStarted = false;
  
  Player() {
    x = 100;
    y = height/2;
    stand = loadImage("alienPink_stand.png");
    jump = loadImage("alienPink_jump.png");
    fall = loadImage("alienPink_hurt.png");
    current = stand;
  }
  
  void display() {
    imageMode(CENTER);
    image(current, x, y);
  }
  
  void update() {
    if(gameStarted == true) {
    if(spaceBarHeld == true) {
      y--;
      current = jump;
    }
    else {
      y++;
      current = fall;
    }
    }
      y = constrain(y, 40, height - 40);
  }
  
  
  
}

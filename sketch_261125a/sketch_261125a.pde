ArrayList<Star> stars;
Player player;

void setup() {
  size(400, 400);
  stars = new ArrayList<Star>();
  for(int i = 0; i < 50; i++) {
    stars.add(new Star());
  }
  player = new Player();
}

void draw() {
  background(0);
  for(int i = 0; i < 50; i++) {
   stars.get(i).display(); 
  }
  player.display();
  player.update();
}

void keyPressed() {
  if(key == ' ') {
    player.spaceBarHeld = true;
    player.gameStarted = true;
  }
}

void keyReleased() {
  if(key == ' ') {
    player.spaceBarHeld = false;
  }
}

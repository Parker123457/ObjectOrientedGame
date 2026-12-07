// represents a asteroid using PVectors physics and dist to check if the player runs into it
class Asteroid {
  // pos tracks location, vel controls speed and direction, and acc allows change in speed
  PVector pos;
  PVector vel;
  PVector acc;
  float size;
  
  Asteroid() {
    // spawns the asteroid on the right side of the screen with random height and size,
    // with negative x-vel to make it move left at different speeds
    pos = new PVector(width, random(height));
    vel = new PVector(random(-4, -2), 0);
    acc = new PVector(0, 0);
    size = random(50, 65);
  }
  
  void display() {
    // draws asteroid as a grey circle at the right side of the screen with a random y value from 0-400
    fill(150);
    stroke(0);
    strokeWeight(2);
    ellipse(pos.x, pos.y, size, size);
  }
  
  
  void update() {
    // updates movement every frame by adding acc to vel,
    // the adding vel to pos so the asteroid moves in a smooth way
    vel.add(acc);
    pos.add(vel);
  }
  
  boolean isOffScreen() {
    // returns true when full asteroid passes the screen so it is removed
    if(pos.x < -size) {
      return true;
    }
    else {
      return false;
    }
  }
  boolean checkCollision(Player p) {
    // measures distance between asteroid and sprite 
    // to see if it is smaller than their combined radius which would mean they collided
    float d = dist(pos.x, pos.y, p.x, p.y);
    if(d < size/2 + 25) {
      return true;
    }
    else {
      return false;
    }
  }
}

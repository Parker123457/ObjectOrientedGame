// repersents the planet that the sprite reaches after winning
class Planet {
  // varibles for the position, diameter, and speed of the planet
  float planetX;
  float planetY;
  float size;
  float speed;
  
  Planet() {
    // spawns planet off right edge of screen with a slow speed
    planetX = width + 200;
    planetY = height/3;
    size = 360;
    speed = 0.5;
  }
  
  void display() {
    // draws blue planet with wierd green circles all over it.
    fill(0, 155, 255);
    noStroke();
    ellipse(planetX, planetY, size, size);
    fill(65, 195, 95);
    stroke(65, 195, 95);
    strokeWeight(40);
    ellipse(planetX - 75, planetY - 45, 85, 45);
    ellipse(planetX - 55, planetY + 60, 65, 45);
    ellipse(planetX - 125, planetY + 15, 35, 25); 
    ellipse(planetX - 100, planetY - 60, 25, 55); 
    ellipse(planetX, planetY, 15, 30);
    ellipse(planetX + 10, planetY - 55, 30, 30);
    ellipse(planetX + 15, planetY + 55, 30, 45);
  }
  
  void update() {
    // moves the planet left across the screen until it reaches width - 60 where it stops
    planetX -= speed;
    if(planetX <= width - 60) {
      speed = 0;
    }
  }
  
  
}

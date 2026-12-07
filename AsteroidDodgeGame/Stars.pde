// repersents a single star in the background
class Star {

float size;
float x;
float y;

Star() {
  // made the star size small and added random values for x, and y so the stars are all over the screen
  size = 5;
  x = random(25, 375);
  y = random(25, 375);
}

void display() {
  // made the star a small white dot at a random location on the screen
  fill(255);
  noStroke();
  ellipse(x, y, size, size);
}
}

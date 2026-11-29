class Star {

float size;
float x;
float y;

Star() {
  size = 5;
  x = random(25, 375);
  y = random(25, 375);
}

void display() {
  fill(255);
  ellipse(x, y, size, size);
}
}

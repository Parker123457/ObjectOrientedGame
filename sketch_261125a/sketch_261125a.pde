ArrayList<Star> stars;

void setup() {
  size(400, 400);
  stars = new ArrayList<Star>();
  for(int i = 0; i < 50; i++) {
    stars.add(new Star());
  }
}

void draw() {
  background(0);
  for(int i = 0; i < 50; i++) {
   stars.get(i).display(); 
  }
}

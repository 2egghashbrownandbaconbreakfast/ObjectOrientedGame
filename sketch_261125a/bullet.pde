class Bullet {
  PVector position1;
  PVector position2;
  PVector velocity;
  PVector size;
  Bullet() {
    position1 = new PVector();
    position2 = new PVector();
    velocity = new PVector(3, 0);
    size = new PVector(10, 25);
  }

  void display(int posx, int posy) {
    position1.x = posx-5;
    position1.y = posy+5;
    position2.x = posx+5;
    position2.y = posy+5;
    noStroke();
    fill(#246AE0);
    ellipse(position1.x, position1.y, size.x, size.y);
    ellipse(position2.x, position2.y, size.x, size.y);
    fill(#DAE3F2);
    ellipse(position1.x, position1.y, size.x/2, size.y/2);
    ellipse(position2.x, position2.y, size.x/2, size.y/2);
  }

  void move() {
    position1.add(velocity);
    position2.add(velocity);
  }
}

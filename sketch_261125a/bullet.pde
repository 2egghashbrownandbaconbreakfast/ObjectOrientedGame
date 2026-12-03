class Bullet {
  PVector position1;
  PVector position2;
  PVector velocity;
  PVector accel;
  PVector size;
  Bullet(float posx, float posy) {
    position1 = new PVector(posx+5, posy+5);
    position2 = new PVector(posx-5, posy+5);
    velocity = new PVector(0, -3);
    accel = new PVector(0, -0.5);
    size = new PVector(7, 25);
  }

  void display() {
    /*position1.x = posx-5;
     position1.y = posy+5;
     position2.x += posx+5;
     position2.y = posy+5;*/
    noStroke();
    fill(#246AE0);
    ellipse(position1.x, position1.y, size.x, size.y);
    ellipse(position2.x, position2.y, size.x, size.y);
    fill(#DAE3F2);
    ellipse(position1.x, position1.y, size.x/2, size.y/1.5);
    ellipse(position2.x, position2.y, size.x/2, size.y/1.5);
  }

  void move() {
    velocity.add(accel);
    position1.add(velocity);
    position2.add(velocity);
  }
  void checkhit() {
    
  }
}

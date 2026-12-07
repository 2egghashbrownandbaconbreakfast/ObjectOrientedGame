class BossBullet {
  PVector position;
  PVector velocity;
  PVector accel;
  PVector size;
  BossBullet(float posx, float posy) {
    position = new PVector(posx, posy);
    velocity = new PVector(0, 3);
    accel = new PVector();
    size = new PVector(16, 16);
  }

  void display() {
    noStroke();
    fill(#D80000);
    ellipse(position.x, position.y, size.x, size.y);
    fill(#F5E1E1);
    ellipse(position.x, position.y, size.x/1.5, size.y/1.5);
  }

  void move() {
    velocity.add(accel);
    position.add(velocity);
  }
  void checkhit() {
    if (ship.position.x > position.x - size.x/2 && ship.position.x < position.x + size.x/2 && ship.position.y > position.y - size.y/2 && ship.position.y < position.y + size.y/2) {
      ship.lives.x -= 1;
      ship.position.x = 200;
      ship.position.y = 500;
    }
  }
}

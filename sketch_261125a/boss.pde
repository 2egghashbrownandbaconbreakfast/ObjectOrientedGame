class Boss {
  PVector bposition;
  int health;
  int size = 16;
  int ypos = 40;
  int attacklength = 0;
  int xpos = 0;
  Boss(float xpos, float ypos, int temphealth) {
    health = temphealth;
    bposition = new PVector(xpos, ypos);
  }
  void display() {
    rect(0, 0, width, 40);
  }

  void die() {
    if (health <= 0) {
      fill(0);
      rect(0, 0, width, height);
      text("YOU WIN! press R to restart", 200, 300);
    }
  }


  void attack3() {
    int size = 15;
    if (attacklength <= 800) {
      for (int i = 0; i <width; i += 50) {
        stroke(#D80000);
        strokeWeight(3);
        fill(#D80000, 100);
        rect(i, 0, size, height);
        if (attacklength == 700) {
          if ((ship.position.x+10 > i && ship.position.x+10 < i+15) || (ship.position.x-10 > i && ship.position.x-10 < i+15)) {
            ship.takedamage();
            fill(#D80000);
          }
        }
        attacklength++;
      }
    }
    if (attacklength >= 800) {
      attacklength = 0;
    }
  }
}

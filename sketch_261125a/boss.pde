class Boss {
  PImage bosssprite;
  PVector bposition;
  float health;
  int size = 16;
  int ypos = 40;
  int attacklength = 0;
  int xpos = 0;
  Boss(float xpos, float ypos, float temphealth) {
    health = temphealth;
    bposition = new PVector(xpos, ypos);
    bosssprite = loadImage("boss (1).png");
  }
  void display() {
    imageMode(CORNER);
    pushMatrix();
    scale(0.3470, 0.3470);
    image(bosssprite, 0, 0);
    popMatrix();
  }

  void die() {
    if (health <= 0) {
      fill(0);
      rect(0, 0, width, height);
    }
  }

  void healthbar(float bhealth) {
    float healthbarsize = map(bhealth, 0, 1000, 0, 400);
    fill(#5CC445);
    noStroke();
    rect(350, 175, 25, healthbarsize);
  }


  void attack3() {
    int size = 15;
    if (attacklength <= 600) {
      for (int i = 0; i <width; i += 50) {
        stroke(#FFF812);
        strokeWeight(3);
        fill(#FFF812, 100);
        rect(i, 0, size, height);
        if (attacklength >= 500) {
          if ((ship.position.x+10 > i && ship.position.x+10 < i+15) || (ship.position.x-10 > i && ship.position.x-10 < i+15)) {
            if(ship.iframe == false){
            ship.takedamage();
            }
          }
        }
        attacklength++;
      }
    }
    if (attacklength >= 600) {
      attacklength = 0;
    }
  }

  void attack2() {
    int size = 15;
    if (attacklength <= 600) {
      for (int i = 25; i <width; i += 50) {
        stroke(#FFF812);
        strokeWeight(3);
        fill(#FFF812, 100);
        rect(i, 0, size, height);
        if (attacklength >= 500) {
          if ((ship.position.x+10 > i && ship.position.x+10 < i+15) || (ship.position.x-10 > i && ship.position.x-10 < i+15)) {
           if(ship.iframe == false){
            ship.takedamage();
            }
          }
        }
        attacklength++;
      }
    }
    if (attacklength >= 600) {
      attacklength = 0;
    }
  }

  void attack4() {
    int size = 15;
    if (attacklength <= 600) {
      for (int i = 0; i <height; i += 50) {
        stroke(#FFF812);
        strokeWeight(3);
        fill(#FFF812, 100);
        rect(0, i, width, size);
        if (attacklength >= 500) {
          if ((ship.position.y+10 > i && ship.position.y+10 < i+15) || (ship.position.y-10 > i && ship.position.y-10 < i+15)) {
            if(ship.iframe == false){
            ship.takedamage();
            }
          }
        }
        attacklength++;
      }
    }
    if (attacklength >= 600) {
      attacklength = 0;
    }
  }

  void attack1() {
    int size = 15;
    if (attacklength <= 600) {
      for (int i = 25; i <height; i += 50) {
        stroke(#FFF812);
        strokeWeight(3);
        fill(#FFF812, 100);
        rect(0, i, width, size);
        if (attacklength >= 500) {
          if ((ship.position.y+10 > i && ship.position.y+10 < i+15) || (ship.position.y-10 > i && ship.position.y-10 < i+15)) {
            if(ship.iframe == false){
            ship.takedamage();
            }
           
          }
        }
        attacklength++;
      }
    }
    if (attacklength >= 600) {
      attacklength = 0;
    }
  }
}

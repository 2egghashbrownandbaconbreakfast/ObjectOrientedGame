class Ship {
  PVector position;
  PVector velocity ;
  PVector acceleration;
  PVector lives;
  PImage shipsprite;
  boolean iframe = false;
  int itimer;

  Ship() {
    position = new PVector(200, 500);
    velocity = new PVector (0, 0);
    acceleration = new PVector(0, 0);
    lives = new PVector(3, 0);
    imageMode(CENTER);
    shipsprite = loadImage("ship (1).png");
  }

  void display() {
    rectMode(CENTER);
    pushMatrix();
    scale(0.333, 0.333);
    image(shipsprite, (position.x* 3)-110, (position.y * 3)-90);
    popMatrix();
    fill(#5CC445, 50);
    stroke(255);
    rect(position.x, position.y, 20, 20);
    rectMode(CORNER);
  }
  void iframes() {
    if (iframe == true) {
      itimer++;
      if (itimer == 60) {
        iframe = false;
        itimer = 0;
      }
    }
  }
  void takedamage() {
    position.x = 200;
    position.y = 500;
    lives.x--;
    iframe = true;
  }

  void lifes() {

    if (lives.x >= 1) {
      pushMatrix();
      scale(0.15, 0.15);
      image(shipsprite, (0* 6.6)+12, (550 * 6.6)+30);
      popMatrix();

      if (lives.x >= 2) {
        pushMatrix();
        scale(0.15, 0.15);
        image(shipsprite, (25* 6.6)+12, (550 * 6.6)+30);
        popMatrix();
        if (lives.x >= 3) {
          pushMatrix();
          scale(0.15, 0.15);
          image(shipsprite, (50* 6.6)+12, (550 * 6.6)+30);
          popMatrix();
        }
      }
    }
  }


  void move(boolean up, boolean down, boolean left, boolean right) {
    position.add(velocity);
    // println(velocity);
    if (position.x+10 > width) {
      position.x = width-11;
    }
    if (position.x-10 < 0) {
      position.x = 0+11;
    }
    if (position.y+10 > height ) {
      position.y = height-11;
    }
    if (position.y-10 < 0) {
      position.y = 0+11;
    }

    if (up == false) {
      acceleration.y = 0;
      velocity.y = acceleration.y;
    }

    if (down == false) {
      velocity.y = 0;
      velocity.y = acceleration.y;
    }
    if (left == false) {
      acceleration.x = 0;
      velocity.x = acceleration.x;
    }

    if (right == false) {
      acceleration.x = 0;
      velocity.x = acceleration.x;
    }

    if (up == true) {
      acceleration.y = -2;
      velocity.y = (acceleration.y);
    }

    if (down == true) {
      acceleration.y = 2;
      velocity.y = (acceleration.y);
    }
    if (left == true) {
      acceleration.x = -2;
      velocity.x = (acceleration.x);
    }

    if (right == true) {
      acceleration.x = 2;
      velocity.x = (acceleration.x);
    }
  }
}

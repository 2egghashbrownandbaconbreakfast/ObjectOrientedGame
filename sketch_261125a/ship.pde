class Ship {
  PVector position;
  PVector velocity ;
  PVector acceleration;
  PVector lives;
  PImage shipsprite;

  Ship() {
    position = new PVector(200, 500);
    velocity = new PVector (0, 0);
    acceleration = new PVector(0, 0);
    lives = new PVector(3, 0);
    shipsprite = loadImage("ship(1).png");
  }

  void display() {
    rectMode(CENTER);
    image(shipsprite,position.x,position.y);
    rect(position.x, position.y, 20, 20);
    rectMode(CORNER);
  }
  void takedamage(){
    position.x = 200;
    position.y = 500;
    lives.x--;
  }

  void lifes() {

    if (lives.x >= 1) {
      rect(50, 550, 10, 10);
      if (lives.x >= 2) {
        rect(70, 550, 10, 10);
        if (lives.x >= 3) {
          rect(90, 550, 10, 10);
        }
      }
    }
  }


  void move(boolean up, boolean down, boolean left, boolean right) {
    position.add(velocity);
    // println(velocity);
    if(position.x+10 > width){
      position.x = width-11;
    }
    if(position.x-10 < 0){
      position.x = 0+11;
    }
    if(position.y+10 > height ){
      position.y = height-11;
    }
    if(position.y-10 < 0){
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

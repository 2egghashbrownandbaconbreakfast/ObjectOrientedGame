class Ship {
  PVector position;
  PVector velocity ;
  PVector acceleration;

  Ship() {
    position = new PVector(200, 500);
    velocity = new PVector (0, 0);
    acceleration = new PVector(0, 0);
  }

  void display(float posx, float posy) {
     /*position.x = posx;
     position.y = posy; */
    rect(position.x, position.y, 20, 20);
    //println(position);
  }


  void move(boolean up, boolean down, boolean left, boolean right) {
    position.add(velocity);
   // println(velocity);
    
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

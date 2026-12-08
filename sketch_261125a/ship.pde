//initilaize class
class Ship {
  //pvector for position
  PVector position;
  //pvector for velocity
  PVector velocity ;
  //pvector for acceleration
  PVector acceleration;
  //pvector for lives
  PVector lives;
  //pimage for ship sprite
  PImage shipsprite;
  //boolean for invinicibility state
  boolean iframe = false;
  //int for invincibility timer
  int itimer;
//ship constructor
  Ship() {
    //set position pvector
    position = new PVector(200, 500);
 //set velocity pvector
    velocity = new PVector (0, 0);
    //set acceleration pvector
    acceleration = new PVector(0, 0);
    //set lives count
    lives = new PVector(3, 0);
    //set imagemode to center
    imageMode(CENTER);
    //load ship sprite image
    shipsprite = loadImage("ship (1).png");
  }
//display method
  void display() {
    rectMode(CENTER);
    //push matrix so code doesnt get broken from scale
    pushMatrix();
    //scale sprite to correct size
    scale(0.333, 0.333);
    //display ship sprite 
    image(shipsprite, (position.x* 3)-110, (position.y * 3)-90);
    //pop matrix to go back to normal
    popMatrix();
    fill(#5CC445, 50);
    stroke(255);
    //rect for hitbox clairity
    rect(position.x, position.y, 20, 20);
    rectMode(CORNER);
  }
  //method for iframes
  void iframes() {
    //if statement for when iframe is true
    if (iframe == true) {
      //iframe timer goes up
      itimer++;
      //when iframe timer is 60
      if (itimer == 60) {
        //set invinicibility to false
        iframe = false;
        //reset timer
        itimer = 0;
      }
    }
  }
  //method for taking damage
  void takedamage() {
    //reset position
    position.x = 200;
    position.y = 500;
    //lower lives
    lives.x--;
    //set invincivitly to true
    iframe = true;
  }
//method for display lives
  void lifes() {
//if statements to display each life icon, puhsing and poping matrix to scale sprite easily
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

//method for movement
  void move(boolean up, boolean down, boolean left, boolean right) {
    //add velo to position
    position.add(velocity);
    //setting borders so ship cant fly off screen.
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

//when passed booleans are false, disable velocity in direction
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
//when passed booleans are true, enable velocity in dirction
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

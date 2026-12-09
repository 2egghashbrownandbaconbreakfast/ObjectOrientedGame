//initialize boss class
class Boss {
  //create pimage boss sprite
  PImage bosssprite;
  //pvector for boss position
  PVector bposition;
  //float for health
  float health;
  //size of attacks
  int size = 15;
  //int for timer for attacklength
  int attacklength = 0;
//boss constructor w temp x y position and a float for health
  Boss(float xpos, float ypos, float temphealth) {
    //set health float to the one passed through the constructor
    health = temphealth;
    //bossposition PVector initialized at temp xy positions
    bposition = new PVector(xpos, ypos);
    //load bosssprite image
    bosssprite = loadImage("boss (1).png");
  }
  //method to display boss
  void display() {
    //set image mode to corner
    imageMode(CORNER);
    //push matrix to scale without ruining other code
    pushMatrix();
    //scale boss sprite to fit on screen
    scale(0.3470, 0.3470);
    //display boss sprite image
    image(bosssprite, 0, 0);
    //pop matrix, change back scale
    popMatrix();
  }
//method to check for death
  void die() {
    //if health is 0 or below, black screen
    if (health <= 0) {
      fill(0);
      rect(0, 0, width, height);
    }
  }
//method to display healthbar, takes boss health float from main tab
  void healthbar(float bhealth) {
    //map healthbar to fit on screen
    float healthbarsize = map(bhealth, 0, 1000, 0, 400);
    fill(#5CC445);
    noStroke();
    //make rectangle as large as mapped health
    rect(350, 175, 25, healthbarsize);
  }

//method for third attack (dont ask whythey are out of order :P )
  void attack3() {
    //if statement with timer to make the attack only last 600 frames
    if (attacklength <= 600) {
      //for loop to create laser attacks across the screen
      for (int i = 0; i <width; i += 50) {
        //attack not filled in when hitbos is innactive
        if(attacklength <= 500){
        fill(#FFF812, 100);
        }
        //attack flashes solid color when attack is active
        if(attacklength >= 500){
        fill(#FFF812);
        }
        stroke(#FFF812);
        strokeWeight(3);
        //rectangles at i position, size of attack size and across the height of screen
        rect(i, 0, size, height);
        //attack is only active for 100 frames at the end of its life, giving time to react
        if (attacklength >= 500) {
          //collision
          if ((ship.position.x+10 > i && ship.position.x+10 < i+15) || (ship.position.x-10 > i && ship.position.x-10 < i+15)) {
            //only damages if not invinceble after taking damage
            if(ship.iframe == false){
              //take damage
            ship.takedamage();
            }
          }
        }
        //incriment attacklength timer
        attacklength++;
      }
    }
    //reset shared attack length timer when it reaches max
    if (attacklength >= 600) {
      attacklength = 0;
    }
  }
//method for second attack 
  void attack2() {
    //if statement with timer to make the attack only last 600 frames
    if (attacklength <= 600) {
       //for loop to create laser attacks across the screen
      for (int i = 25; i <width; i += 50) {
        stroke(#FFF812);
        strokeWeight(3);
        //attack not filled in when hitbos is innactive
        if(attacklength <= 500){
        fill(#FFF812, 100);
        }
        //attack flashes solid color when attack is active
        if(attacklength >= 500){
        fill(#FFF812);
        }
        //rectangles at i position, size of attack size and across the height of screen
        rect(i, 0, size, height);
          //attack is only active for 100 frames at the end of its life, giving time to react
        if (attacklength >= 500) {
           //collision
          if ((ship.position.x+10 > i && ship.position.x+10 < i+15) || (ship.position.x-10 > i && ship.position.x-10 < i+15)) {
             //only damages if not invinceble after taking damage
            if(ship.iframe == false){
            ship.takedamage();
            }
          }
        }
         //incriment attacklength timer
        attacklength++;
      }
    }
      //reset shared attack length timer when it reaches max
    if (attacklength >= 600) {
      attacklength = 0;
    }
  }
//method for second attack 
  void attack4() {
  //if statement with timer to make the attack only last 600 frames
    if (attacklength <= 600) {
       //for loop to create laser attacks across the screen
      for (int i = 0; i <height; i += 50) {
        stroke(#FFF812);
        strokeWeight(3);
        //attack not filled in when hitbos is innactive
        if(attacklength <= 500){
        fill(#FFF812, 100);
        }
        //attack flashes solid color when attack is active
        if(attacklength >= 500){
        fill(#FFF812);
        }
        //rectangles at i position, size of attack size and across the width of screen
        rect(0, i, width, size);
          //attack is only active for 100 frames at the end of its life, giving time to react
        if (attacklength >= 500) {
           //collision
          if ((ship.position.y+10 > i && ship.position.y+10 < i+15) || (ship.position.y-10 > i && ship.position.y-10 < i+15)) {
             //only damages if not invinceble after taking damage
            if(ship.iframe == false){
            ship.takedamage();
            }
          }
        }
         //incriment attacklength timer
        attacklength++;
      }
    }
      //reset shared attack length timer when it reaches max
    if (attacklength >= 600) {
      attacklength = 0;
    }
  }
//method for second attack 
  void attack1() {
     //if statement with timer to make the attack only last 600 frames
    if (attacklength <= 600) {
       //for loop to create laser attacks across the screen
      for (int i = 25; i <height; i += 50) {
        stroke(#FFF812);
        strokeWeight(3);
        //attack not filled in when hitbos is innactive
        if(attacklength <= 500){
        fill(#FFF812, 100);
        }
        //attack flashes solid color when attack is active
        if(attacklength >= 500){
        fill(#FFF812);
        }
        //rectangles at i position, size of attack size and across the width of screen
        rect(0, i, width, size);
          //attack is only active for 100 frames at the end of its life, giving time to react
        if (attacklength >= 500) {
           //collision
          if ((ship.position.y+10 > i && ship.position.y+10 < i+15) || (ship.position.y-10 > i && ship.position.y-10 < i+15)) {
              //only damages if not invinceble after taking damage
            if(ship.iframe == false){
            ship.takedamage();
            }
           
          }
        }
         //incriment attacklength timer
        attacklength++;
      }
    }
      //reset shared attack length timer when it reaches max
    if (attacklength >= 600) {
      attacklength = 0;
    }
  }
}

//initialize bullet class
class Bullet {
  //pvector for first bullet position
  PVector position1;
  //pvector for second bullet position
  PVector position2;
  //pvector for velocity
  PVector velocity;
  //pvector for acceleratiom
  PVector accel;
  //pvector for size
  PVector size;
  //bullet object constructor with temp x,y coordinates
  Bullet(float posx, float posy) {
    //set position 1 vector to temp cords, offset right
    position1 = new PVector(posx+5, posy+5);
    //set position 2 vector to temp cords, offset left
    position2 = new PVector(posx-5, posy+5);
    //set velo pvector speed
    velocity = new PVector(0, -3);
    //set acceleration pvector
    accel = new PVector(0, -0.5);
    //set size pvector
    size = new PVector(7, 25);
  }
  //method to display bullets
  void display() {

    noStroke();
    fill(#246AE0);
    //spawn 2 ellipse at position 1 and 2 pvector using size pvector
    ellipse(position1.x, position1.y, size.x, size.y);
    ellipse(position2.x, position2.y, size.x, size.y);
    fill(#DAE3F2);
    //spawn 2 smaller ellipse at position 1 and 2, different color, smaller than other ellipse aswell
    ellipse(position1.x, position1.y, size.x/2, size.y/1.5);
    ellipse(position2.x, position2.y, size.x/2, size.y/1.5);
  }
  // method for movement of bullet
  void move() {
    //add acceleration to velocity
    velocity.add(accel);
    //att velocity to position
    position1.add(velocity);
    position2.add(velocity);
  }
}

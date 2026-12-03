Ship ship;
Bullet bullet;
boolean upkey = false;
boolean downkey = false;
boolean leftkey = false;
boolean rightkey = false;
boolean shootbullet = false;
ArrayList<Bullet> bullets = new ArrayList<Bullet>();

void setup(){
  size(400,600);
  ship = new Ship();
  bullet = new Bullet(ship.position.x,ship.position.y);
}

void draw(){
  println(shootbullet);
  background(25);
  ship.display(200,500);
  ship.move(upkey,downkey,leftkey, rightkey);
  //println(upkey);
  
  if(shootbullet == true){
    for(int b = 0; b < bullets.size(); b++){
      Bullet volley = bullets.get(b);
      volley.display();
      volley.move();
      println(b);
    }
  }
  
}

void keyPressed(){
  
    if (keyCode == DOWN){
      downkey = true;
    }
    if (keyCode == UP){
      upkey = true;
    }
    if (keyCode == RIGHT){
      rightkey = true;
    }
    if (keyCode == LEFT){
      leftkey = true;
    }
    if(key == ' '){
      shootbullet = true;
    }
  }

void keyReleased(){
  
    if (keyCode == DOWN){
      downkey = false;
    }
    if (keyCode == UP){
      upkey = false;
    }
    if (keyCode == RIGHT){
      rightkey = false;
    }
    if (keyCode == LEFT){
      leftkey = false;
    }
    if(key == ' '){
      shootbullet = false;
    }
  }

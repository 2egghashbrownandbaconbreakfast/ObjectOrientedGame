//initialize ship
Ship ship;
//initialize boss
Boss boss;

int attackpattern = 1;
//create booleans for movement
boolean upkey = false;
boolean downkey = false;
boolean leftkey = false;
boolean rightkey = false;
//boolean to check whether the player is shooting
boolean shootbullet = false;
boolean doattack3 = false;
//int for bullet fire rate
int bulletreload;
//boss health float
float bosshealth = 1000;
//arraylist to spawn bullet objects when shooting
ArrayList<Bullet> bullets = new ArrayList<Bullet>();


void setup() {
  //canvas size
  size(400, 600);
  //constructor for ship object
  ship = new Ship();
  //constructor for boss object
  boss = new Boss(200, 0, bosshealth);
}

void draw() {
  println(ship.iframe);
  println(ship.itimer);
  background(25);
  ship.iframes();

if(frameCount % 600 == 0){
  attackpattern++;
  if(attackpattern >= 4){
    attackpattern = 1;
  }
}
if(attackpattern == 1){
  boss.attack1();
}
if(attackpattern == 2){
  boss.attack2();
}
if(attackpattern == 3){
  boss.attack3();
}
if(attackpattern == 4){
  boss.attack4();
}


  boss.healthbar(bosshealth);
  boss.display();
  ship.lifes();


  boss.die();
  ship.move(upkey, downkey, leftkey, rightkey);


  for (int b = 0; b < bullets.size(); b++) {

    Bullet volley = bullets.get(b);

    volley.display();
    volley.move();
   
    if (volley.position1.y < 20) {
      bullets.remove(0);
      bosshealth -= 15;
    }
  }
  bulletreload = frameCount%15;

  if (shootbullet == true) {
    if (bulletreload == 1) {
      bullets.add(new Bullet(ship.position.x, ship.position.y));
    }
  }
  ship.display();
  if (bosshealth <= 0) {
    fill(0);
    rect(0, 0, width, height);
    fill(255);
    textSize(32);
    text("YOU WIN! press R to restart", 20, 300);
    if (keyPressed) {
      if (key == 'r' || key == 'R')
        bosshealth = 1000;
      ship.lives.x = 3;
      ship.position.x = 200;
      ship.position.y = 500;
    }
  }
  if (ship.lives.x <= 0) {
    fill(0);
    rect(0, 0, width, height);
    fill(255);
    textSize(32);
    text("YOU LOSE. press R to restart", 12, 300);
    if (keyPressed) {
      if (key == 'r' || key == 'R')
        bosshealth = 1000;
      ship.lives.x = 3;
      ship.position.x = 200;
      ship.position.y = 500;
    }
  }
}
void keyPressed() {

  if (keyCode == DOWN) {
    downkey = true;
  }
  if (keyCode == UP) {
    upkey = true;
  }
  if (keyCode == RIGHT) {
    rightkey = true;
  }
  if (keyCode == LEFT) {
    leftkey = true;
  }
  if (key == ' ') {
    shootbullet = true;
  }
}

void keyReleased() {

  if (keyCode == DOWN) {
    downkey = false;
  }
  if (keyCode == UP) {
    upkey = false;
  }
  if (keyCode == RIGHT) {
    rightkey = false;
  }
  if (keyCode == LEFT) {
    leftkey = false;
  }
  if (key == ' ') {
    shootbullet = false;
  }
}

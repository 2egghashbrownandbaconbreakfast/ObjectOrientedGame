//initialize ship
Ship ship;
//initialize boss
Boss boss;
//int to control attcak pattern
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
 
  background(25);
  
 //run method to have 60 frames of invinicibility when taking damaga
  ship.iframes();
//change attack every 600 frames
  if (frameCount % 600 == 0) {
    attackpattern++;
    //reset attack pattern back to begginning when complete
    if (attackpattern >= 5) {
      attackpattern = 1;
    }
  }
  //use first attack when attack pattern = 1
  if (attackpattern == 1) {
    boss.attack1();
  }
  
  //use second attack when attack pattern = 2
  if (attackpattern == 2) {
    boss.attack2();
  }
  
  //use third attack when attack pattern = 3
  if (attackpattern == 3) {
    boss.attack3();
  }
  
  //use fourth attack when attack pattern = 4
  if (attackpattern == 4) {
    boss.attack4();
  }

//display boss healthbar
  boss.healthbar(bosshealth);
  //display boss sprite
  boss.display();
  //display ship lives
  ship.lifes();

//activate when boss dies
  boss.die();
  //control ship movement, passes booleans to method
  ship.move(upkey, downkey, leftkey, rightkey);

//array for bullets firing
  for (int b = 0; b < bullets.size(); b++) {
//grab specific bullet
    Bullet volley = bullets.get(b);
//display bullet
    volley.display();
    //move bullet
    volley.move();
//if bullet reaches the top of the screen, remove it from the array and remove boss health
    if (volley.position1.y < 20) {
      bullets.remove(0);
      bosshealth -= 15;
    }
  }
  //int to work as timer betweeneach bullet firing
  bulletreload = frameCount%15;
//if shootbullet (spacebar) is true, add new bullet to the array
  if (shootbullet == true) {
    if (bulletreload == 1) {
      bullets.add(new Bullet(ship.position.x, ship.position.y));
    }
  }
  //display ship sprite
  ship.display();
  //if boss health reaches 0, display win screeen
  if (bosshealth <= 0) {
    fill(0);
    rect(0, 0, width, height);
    fill(255);
    textSize(32);
    text("YOU WIN! press R to restart", 20, 300);
    //if the player presses r on the win screen, reset the game
    if (keyPressed) {
      if (key == 'r' || key == 'R') {
        bosshealth = 1000;
        ship.lives.x = 3;
        ship.position.x = 200;
        ship.position.y = 500;
      }
    }
  }
  //if the player runs out of live, display the lose win
  if (ship.lives.x <= 0) {
    fill(0);
    rect(0, 0, width, height);
    fill(255);
    textSize(32);
    text("YOU LOSE. press R to restart", 12, 300);
    //if the player presses r on the lose screen, reset the game
    if (keyPressed) {
      if (key == 'r' || key == 'R') {
        bosshealth = 1000;
        ship.lives.x = 3;
        ship.position.x = 200;
        ship.position.y = 500;
      }
    }
  }
}
//change movement booleans to true when key is pressed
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
  //set shooting boolean to true when space key is pressed
  if (key == ' ') {
    shootbullet = true;
  }
}

//change movement booleans to false when key is released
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
  
  //set shooting boolean to false when space key is released
  if (key == ' ') {
    shootbullet = false;
  }
}

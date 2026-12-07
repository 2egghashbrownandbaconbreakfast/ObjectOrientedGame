Ship ship;
Boss boss;
Bullet bullet;

boolean upkey = false;
boolean downkey = false;
boolean leftkey = false;
boolean rightkey = false;
boolean shootbullet = false;
int bulletreload;
int bosshealth = 2000;
ArrayList<Bullet> bullets = new ArrayList<Bullet>();

void setup() {
  size(400, 600);
  ship = new Ship();
  bullet = new Bullet(ship.position.x, ship.position.y);
  boss = new Boss(200,0,bosshealth);
}

void draw() {
  println(bosshealth);
  background(25);
  boss.attack3();
  ship.display(200, 500);
  ship.move(upkey, downkey, leftkey, rightkey);
  //println(upkey);

  for (int b = 0; b < bullets.size(); b++) {

    Bullet volley = bullets.get(b);

    volley.display();
    volley.move();
    println(bullets.size());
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

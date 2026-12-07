class Boss {
  PVector bposition;
  int health;
  int size = 16;
  int ypos = 40;
  int attacklength = 0;
  int xpos = 0;
  Boss(float xpos, float ypos, int temphealth) {
    health = temphealth;
    bposition = new PVector(xpos, ypos);
  }
  void display() {
  }

  void die() {
    if (health >= 0) {
    }
  }

  void attack1() {
    ArrayList<BossBullet> bullets = new ArrayList<BossBullet>();

    println(attacklength);
    if (attacklength <=  900) {

      bullets.add(new BossBullet(xpos, 40));

      for (int i = 0; i < bullets.size(); i++) {
        BossBullet attack1 = bullets.get(i);
        attack1.display();
        attack1.move();
      }
    }
    attacklength++;
  }

  void attack2() {
    float[] location = new float[6];
    stroke(#D80000);
    strokeWeight(3);
    fill(#D80000,100);
    for(int i = 0; i < location.length;i++){
      location[i] = random(125);
      float size = random(125);
      ellipse(random(400),random(600),location[i],location[i]);
    }
  }
  
  void attack3(){
    int size = 15;
    for(int i = 0; i <width; i += 50){
    stroke(#D80000);
    strokeWeight(3);
    fill(#D80000,100);
    rect(i,0,size,height);
    }
    
  }
}

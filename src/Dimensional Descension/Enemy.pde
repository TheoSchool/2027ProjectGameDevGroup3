class Enemy {
  // Member Variables
  float x, y;
  float speed;
  int w, h;
  PImage pI;
  float health;

  // Constructor
  Enemy(float startX, float startY) {
    x = startX;
    y = startY;
    w = 40;
    h = 40;
    pI=loadImage("Parasite.png");
    speed = 3;
    health = 100;
isHit=true;
    }

  void display() {
    fill(220, 40, 40); 
    //ellipse(x, y, w, h);
    
    // If using an image:
    // if (pI != null) {
       image(PI, x, y, w, h);
    // }
fill(225);
text(health,TOP,CENTER);
  }

  void move() {
    y += speed;

    if (y > height + h) {
      y = -h;
      x = random(width);
    }
  }

  boolean checkCollision(Player p) {
    float distance = dist(x, y, p.x, p.y);
    return distance < (w / 2.0 + p.w / 2.0);
  }
}

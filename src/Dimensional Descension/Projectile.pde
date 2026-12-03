// By Theo
class Projectile {
  int x, y, w, h, speed;
  PImage l1;
  
  Projectile(int x, int y) {  
    this.x = x;
    this.y = y;
    w = 8;
    h = 12;
    speed = 5;
    l1 = loadImage("Bullet.png"); // Load image once when the object is created
  }

void display() {
  imageMode(CENTER);
  noTint(); // Resets any global image coloring/transparency set elsewhere
  image(l1, x, y); // Draws at original image size to test visibility
}
  

  void move() {
    y = y - speed;
  }

  boolean isOffScreen() {
    return y < -h;
  }

  boolean isHit(Enemy r) {
    float d = dist(x, y, r.x, r.y);
    return d < 50;
  }
}

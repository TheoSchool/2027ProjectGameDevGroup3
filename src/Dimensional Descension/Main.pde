// Group 3 Project Gamedev 2027 by Theo Heisler, Julian Bryson, and Sam Sharma //

import processing.sound.*;
import gifAnimation.*;
Player player01;
Enemy enemy01;
ArrayList<Player> player = new ArrayList<Player>();
ArrayList<Enemy> enemy = new ArrayList<Enemy>();
ArrayList<Projectile> projectile = new ArrayList<Projectile>();
PImage King;
int w,s,d,a,projectilespeed,score,gameState;
boolean play;

void setup() {
size(800,600);
imageMode(CENTER);
player.add(new Player());
parasiteImg=loadImage("Parasite.png");
enemy.add(new Enemy(int(random(width)),-60));
}
void draw() {
if(gameState ==0){
startScreen();
} else if (gameState ==1) 
background(50,80,77);
for (Player p : player) {
p.move();
p.displayed();

}

   for(int i=projectile.size()-1; i>=0; i--) {
    Projectile proj= projectile.get(i);
    proj.move();
    proj.display();
    }

   for (Enemy e : enemy) {
   e.move();
  e.displayed();
}
if(gameState==0) {
startScreen();
} else if (gameState ==1);

}
void keyPressed() {
if(gameState ==0){
gameState =1;
}
for (Player p : player) {
 if (key == 'w' || key == 'W' || keyCode == UP)    p.moveUp = true;
 if (key == 's' || key == 'S' || keyCode == DOWN)  p.moveDown = true;
 if (key == 'a' || key == 'A' || keyCode == LEFT)  p.moveLeft = true;
 if (key == 'd' || key == 'D' || keyCode == RIGHT) p.moveRight = true;
p.move();
p.displayed();

if (key =='c'|| key == 'C') {  
  //  projectile.add(new Projectile(p.x,p.y));
  }
 }

}

void keyReleased(){
for (Player p : player) {
    if (key == 'w' || key == 'W' || keyCode == UP)    p.moveUp = false;
    if (key == 's' || key == 'S' || keyCode == DOWN)  p.moveDown = false;
    if (key == 'a' || key == 'A' || keyCode == LEFT)  p.moveLeft = false;
    if (key == 'd' || key == 'D' || keyCode == RIGHT) p.moveRight = false;
    p.move();
    p.displayed();
}
}

void startScreen () {
 background(40,18,225); 
fill(225);
textSize(40);
TextAlign(CENTER,CENTER);
text("Press any key to start Dimensional Decension",width/2,height/2);
}

void mousePressed(){
if (gameState ==0) {
gameState =1; 
}
}

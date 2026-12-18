// Group 3 Project Gamedev 2027 by Theo Heisler, Julian Bryson, and Sam Sharma //

import processing.sound.*;
import gifAnimation.*;
Player p1;
Enemy enemy01;
ArrayList<Player> player = new ArrayList<Player>();
ArrayList<Enemy> enemy = new ArrayList<Enemy>();
ArrayList<Projectile> projectile = new ArrayList<Projectile>();
PImage King, parasiteImg;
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
}


void keyPressed() {
  if (key == 'w' || key == 'W') {
    p1.move('w');
  } else if (key == 's' || key == 'S') {
    p1.move('s');
  } else if (key == 'a' || key == 'A') {
    p1.move('a');
  } else if (key == 'd' || key == 'D') {
    p1.move('d');
  }
}


void startScreen () {
 background(40,18,225); 
fill(225);
textSize(40);
textAlign(CENTER,CENTER);
text("Press any key to start Dimensional Decension",width/2,height/2);
}

void mousePressed(){
if (gameState ==0) {
gameState =1; 
}
}
gameState =1; 
}
}

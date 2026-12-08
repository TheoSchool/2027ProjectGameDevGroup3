class Player {
 // Member Variable  
int w,h;
float x,y;
PImage pI;
float health,speed;

// Constuctor
Player() {
x=50;
y=50;
w=50;
h=50;
pI=loadImage("placeholder.png");
speed=5;
health=100; 
}

// Member Methods
void displayed() {
image(pI,x,y);
fill(22,200,9);
//ellipse(x,y,w,h); 
textSize(20);
textAlign(LEFT,LEFT);
text(health,CENTER,RIGHT);
textAlign(LEFT,LEFT);
textSize(20);
text(score,TOP,LEFT);
}

void move() {
if (moveUp) y-=speed;
if (moveDown) y+=speed;
if (moveLeft) x-=speed;
if (moveRight) x+=speed;
}


}

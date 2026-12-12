PImage bg;


void setup(){
  size(400,400);
  bg = loadImage("background.png");
}

void draw(){
  background(255);
  image(bg,0,0);
}

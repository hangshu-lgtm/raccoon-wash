raccoon rc;
PImage bg;
PImage rcf1;
PImage rcf2;
int rcframe = 1;


void setup(){
  size(400,400);
  bg = loadImage("background.png");
  rcf1 = loadImage("wash 1.png");
  rcf2 = loadImage("wash 2.png");
  rc = new raccoon();
}

void draw(){
  background(255);
  image(bg,0,0);
  rc.display();
}


void mousePressed(){
  
  rcframe = -rcframe;
  
}

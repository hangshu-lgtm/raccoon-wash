raccoon rc;
items it;
PImage bg;
PImage rcf1;
PImage rcf2;
PImage cupiw; //cup in water
PImage clip;
int rcframe = 1;


void setup(){
  size(400,400);
  bg = loadImage("background.png");
  rcf1 = loadImage("wash 1.png");
  rcf2 = loadImage("wash 2.png");
  cupiw = loadImage("cup in water.png");
  clip = loadImage("clip.png");
  rc = new raccoon();
  it = new items();
}

void draw(){
  background(255);
  image(bg,0,0);
  
  //make the water area rect
  stroke(3);
  fill(70,209,227);
  rect(-10,180,500,500);
  fill(58,143,154);
  rect(-10,360,500,500);
  
  it.itfloat();
  //it.collision();
  it.display();
  rc.display();
    it.collision();
}


void mousePressed(){
  
  rcframe = -rcframe;
  
}

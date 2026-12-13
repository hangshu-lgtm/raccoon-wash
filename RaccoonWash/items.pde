class items{

  float v = 0.5; //velocity
  PVector position;
  PVector cupv; // cup velocity
  PVector clipv; //clip velocity
  PVector cuppos; //cup position  
  PVector clippos;//clip position
  
   items(){
    cuppos = new PVector(random(width),random(height));
    clippos = new PVector(random(width),random(height));   
    cupv = new PVector(v,v);
    clipv = new PVector(v,v);
    
    //cup spawn
    while(cuppos.x >=395 ||cuppos.x <=0 || cuppos.y <=185 ||cuppos.y >= 395){
      cuppos = new PVector(random(width),random(height));
    }
    
    //clip spawn
    while(clippos.x >=395 ||clippos.x <=0 || clippos.y <=185 ||clippos.y >= 395){
      clippos = new PVector(random(width)-200,random(height));
    }
  }
  
  void display(){  //display items
  
  //check position
  println("cup x",cuppos.x);
  println("cup y",cuppos.y);
  println("clip x",clippos.x);
  println("clip.y",clippos.y);
  println("---------------------------");
  
  
    image(cupiw,cuppos.x -40 ,cuppos.y -40);
    image(clip,clippos.x -24 ,clippos.y - 24);
  }
  
  void itfloat(){ // made items float on water
    
    cuppos.add(cupv);
    clippos.add(clipv);
    
  } //float end
  
  void collision(){
    
    //cup edge collision
    fill(255);
    ellipse(cuppos.x,cuppos.y,60,60);
    if(cuppos.x <= 20 || cuppos.x >=380){
      cupv.x = -cupv.x; } // horizontal
    if(cuppos.y >= 380 || cuppos.y <= 200){
      cupv.y = -cupv.y; } // vertical
    
    //clip edge collision
    ellipse(clippos.x,clippos.y,40,40);
    if(clippos.x <= 20 || clippos.x >=380){
      clipv.x = -clipv.x;} // horizontal
    if(clippos.y >= 380 || clippos.y <= 200){
      clipv.y = -clipv.y;}// vertical
      
    // collision between items
    if(dist(cuppos.x,cuppos.y,clippos.x,clippos.y) <= 30+20){
      cupv.x = -cupv.x; cupv.y = -cupv.y;
      clipv.x = -clipv.x; clipv.y = - clipv.y;
      
    } 
    
    
  } //collision end
  
} // class end

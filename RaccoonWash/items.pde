class items{
  
  float v = 0.8; //velocity
  PVector position;
  PVector cupvelocity;
  PVector clipvelocity;
  PVector cuppos; //cup position  
  PVector clippos;//clip position
  
  items(){
    cuppos = new PVector(random(width),random(height));
    clippos = new PVector(random(width),random(height));
    
    //direction
    cupvelocity = PVector.random2D();
    clipvelocity = PVector.random2D();
    
    cupvelocity.mult(v);
    clipvelocity.mult(v);
    
    
    //cup spawn
    while(sq((200 - cuppos.x))/sq(300/2) + sq((400 - cuppos.y))/sq(400/2) >=1){
      cuppos = new PVector(random(width),random(height));
    }
    
    //clip spawn
    while(sq((200 - clippos.x))/sq(300/2) + sq((400 - clippos.y))/sq(400/2) >=1){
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
  
  void itfloat(){  //items float on water
  
  //cup
    //cuppos.x = cuppos.x + cupvelocity;
    //cuppos.y = cuppos.y + cupvelocity;
    cuppos.add(cupvelocity);
    
    //clip
    //clippos.x = clippos.x + clipvelocity;
    //clippos.y = clippos.y + clipvelocity;
    clippos.add(clipvelocity);
    
  }
  
  void collision(){
  
    //ellipse(200,400,300,400); //water range
    
    ellipse(cuppos.x,cuppos.y,40,40);  //cup collision
    if(sq((200 - cuppos.x))/sq(300/2) + sq((400 - cuppos.y))/sq(400/2) >= 1 || cuppos.y >= 400){
      //cupvelocity = -cupvelocity;
      cupvelocity = PVector.random2D(); //random direction
      cupvelocity.mult(-v);
      
    }
    
    ellipse(clippos.x,clippos.y,30,30); // clip collision
    if(sq((200 - clippos.x))/sq(300/2) + sq((400 - clippos.y))/sq(400/2) >= 1 || clippos.y >= 400){
      //clipvelocity = -clipvelocity;
      clipvelocity = PVector.random2D();
      clipvelocity.mult(-v);
    }
  }
  
}

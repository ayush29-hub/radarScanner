import processing.serial.*;
Serial radar;

float[] data;
float angle;
float dist;

void setup(){
  size(780, 500);
  //RadarArduino
  //printArray(Serial.list());
  radar = new Serial(this, Serial.list()[2], 9600);
  data = new float[2];
  radar.bufferUntil('\n');
}

void draw(){
  angle = data[0];
  dist = data[1];
  //background(0);
  fill(0, 30);
  noStroke();
  rect(0, 0, width, height);
  
  translate(width/2, height - 10);
  drawGrid();
  refreshLine();
  objectDetector();
 
  //Value printing
  if(data.length >= 2){
    printArray(data);
  }
  
}

void serialEvent(Serial radar){
  String incoming = radar.readStringUntil('\n');
  if(incoming != null){
    incoming = trim(incoming);
    String[] rawData = splitTokens(incoming, " ,\n");
    
    for(int i = 0; i < rawData.length; i++){
      data[i] = float(rawData[i]);
    }
  }
}

void drawGrid(){
  
  //arc 
  
  noFill();
  strokeWeight(3);
  stroke(0, 200, 0);
  arc(0, 0, 700, 700, PI, TWO_PI);
  arc(0, 0, 466, 466, PI, TWO_PI);
  arc(0, 0, 233, 233, PI, TWO_PI);
  stroke(0, 200, 0, 50); //trigger arc
  arc(0, 0, 350, 350, PI, TWO_PI);
  
  //display
  fill(255);
  text(30 + "cm", 7, -353);
  text(20 + "cm", 7, -236);
  text(10 + "cm", 7, -119);
  text(15 + "cm", 7, -178);
  
  //30degree angle separator
  stroke(0, 200, 0);
  strokeWeight(4);
  for(int i = 0; i < 7; i++){
    pushMatrix();
    rotate(radians(i*30));
    text(i*30, -380, 0); //degree typed
    line(0, 0, -355, 0);
    popMatrix();
  }
  
  //1 degree separator
  stroke(0, 100, 0, 20);
  for(int i = 0; i < 180; i++){
    pushMatrix();
    rotate(radians(i*1));
    line(0, 0, -355, 0);
    popMatrix();
  }
}

//rotating & refreshing line
void refreshLine(){
  pushMatrix();
  rotate(radians(angle));
  stroke(0, 200, 0);
  line(0, 0, -355, 0);
  popMatrix();
}

void objectDetector(){  
  if(dist <= 30){
    for(float i = angle; i <= angle; i++){
      rotate(radians(angle));
      float x = map(dist, 0, 30, 0, -355);
      stroke(127, 0, 0);
      line(-355, 0, x, 0);
    }   
  }
}

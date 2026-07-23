//Servo
#include<Servo.h>
Servo myServo;
int servoPin = 3;

//Dist Sensor
int trigPin = 10;
int echoPin = 11;
float dist;

//buzzer
int buzzPin = 12;

void setup() {
  // put your setup code here, to run once:
  Serial.begin(9600);

  //Servo
  myServo.attach(servoPin);

  //Dist Sensor
  pinMode(trigPin, OUTPUT);
  pinMode(echoPin, INPUT);

  //buzzer
  pinMode(buzzPin, OUTPUT);
}

void loop() {
  // put your main code here, to run repeatedly:
  for(int i = 0; i < 180; i++){
    myServo.write(i);
    dist = distance();
    buzzer(dist);
    printSerial(i, dist);
    delay(30);
  }
  for(int i = 180; i > 0; i--){
    myServo.write(i);
    dist = distance();
    buzzer(dist);
    printSerial(i, dist);
    delay(30);
  } 
}

float distance(){
  digitalWrite(trigPin, LOW);
  delayMicroseconds(2);
  digitalWrite(trigPin, HIGH);
  delayMicroseconds(10);
  digitalWrite(trigPin, LOW);
  long tof = pulseIn(echoPin, HIGH, 30000);
  float length = ((9.1/575.)*tof) - ((9.1*230.)/575.) + 4.4;
  return length;
}

void printSerial(int angle, float distant){
  Serial.print(angle);
  Serial.print(", ");
  Serial.println(distant);
}

void buzzer(float dist){
  if(dist <= 15){
    digitalWrite(buzzPin, HIGH);
    delay(50);
    digitalWrite(buzzPin, LOW);
    delay(50);
  }else{
    digitalWrite(buzzPin, LOW);
  }
}

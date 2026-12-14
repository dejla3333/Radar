#include <Servo.h>

Servo radarServo;

// Pins
const int trigPin = 9;
const int echoPin = 10;
const int greenLED = 4;
const int redLED = 5;
const int buzzer = 3;
const int servoPin = 6;

// Radar settings
const int detectionDistance = 20;
const int moveInterval = 25;

int angle = 0;
int direction = 1;

bool objectDetected = false;

int clearCount = 0;

unsigned long previousMoveTime = 0;
unsigned long previousSendTime = 0;

float distance = 999;

// Measure distance
float getDistance() {

  digitalWrite(trigPin, LOW);
  delayMicroseconds(2);

  digitalWrite(trigPin, HIGH);
  delayMicroseconds(10);

  digitalWrite(trigPin, LOW);

  long duration = pulseIn(echoPin, HIGH, 25000);

  if (duration == 0) {
    return 999;
  }

  return duration * 0.0343 / 2;
}

void setup() {

  Serial.begin(9600);

  pinMode(trigPin, OUTPUT);
  pinMode(echoPin, INPUT);

  pinMode(greenLED, OUTPUT);
  pinMode(redLED, OUTPUT);
  pinMode(buzzer, OUTPUT);

  radarServo.attach(servoPin);

  radarServo.write(angle);

  digitalWrite(greenLED, HIGH);
  digitalWrite(redLED, LOW);
  digitalWrite(buzzer, LOW);
}

void loop() {

  distance = getDistance();

  // Object detection
  if (distance <= detectionDistance) {

    objectDetected = true;
    clearCount = 0;

  }

  // Check if object has moved away
  if (objectDetected) {

    if (distance > detectionDistance) {
      clearCount++;
    } else {
      clearCount = 0;
    }

    if (clearCount >= 3) {
      objectDetected = false;
      clearCount = 0;
    }
  }

  // Alert system
  if (objectDetected) {

    digitalWrite(greenLED, LOW);
    digitalWrite(redLED, HIGH);
    digitalWrite(buzzer, HIGH);

    // Keep servo at detected angle
    radarServo.write(angle);

  }

  else {

    digitalWrite(greenLED, HIGH);
    digitalWrite(redLED, LOW);
    digitalWrite(buzzer, LOW);

    // Continue scanning
    if (millis() - previousMoveTime >= moveInterval) {

      previousMoveTime = millis();

      angle += direction;

      if (angle >= 180) {
        angle = 180;
        direction = -1;
      }

      if (angle <= 0) {
        angle = 0;
        direction = 1;
      }

      radarServo.write(angle);
    }
  }

  // Send data to Processing
  if (millis() - previousSendTime >= 40) {

    previousSendTime = millis();

    Serial.print(angle);
    Serial.print(",");

    Serial.print(distance);
    Serial.print(",");

    Serial.println(objectDetected ? 1 : 0);
  }
}
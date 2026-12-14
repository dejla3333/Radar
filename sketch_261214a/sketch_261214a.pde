import processing.serial.*;

Serial radarPort;

// Change COM5 if your Arduino uses another port
String portName = "COM5";

int currentAngle = 0;
float currentDistance = 999;
boolean objectDetected = false;

float maxDistance = 100;

float[] echoDistance = new float[181];
boolean[] echoValid = new boolean[181];

int centerX;
int centerY;
int radarRadius = 280;

void setup() {

  size(1000, 720);

  surface.setTitle("SMART ARDUINO RADAR");

  centerX = width / 2;
  centerY = height - 85;

  println(Serial.list());

  radarPort = new Serial(this, portName, 9600);
  radarPort.clear();
  radarPort.bufferUntil('\n');

}

void draw() {

  background(2, 12, 12);

  drawHeader();
  drawRadar();
  drawScanLine();
  drawDetectedObjects();
  drawInformation();
  drawFooter();

}

// Receive Arduino data
void serialEvent(Serial port) {

  String data = port.readStringUntil('\n');

  if (data == null) return;

  data = trim(data);

  String[] values = split(data, ',');

  if (values.length == 3) {

    try {

      currentAngle = constrain(
        int(float(values[0])), 0, 180
      );

      currentDistance = float(values[1]);

      objectDetected = int(values[2]) == 1;

      int a = currentAngle;

      if (currentDistance >= 2 &&
          currentDistance <= maxDistance) {

        echoDistance[a] = currentDistance;
        echoValid[a] = true;

      } else {

        echoValid[a] = false;

      }

    }
    catch(Exception e) {
      println("Invalid serial data");
    }
  }
}

// Header
void drawHeader() {

  textAlign(CENTER);

  fill(0, 255, 130);
  textSize(28);

  text("SMART RADAR SYSTEM", width/2, 42);

  stroke(0, 130, 75);
  line(100, 65, width-100, 65);

  fill(120, 180, 150);
  textSize(12);

  text("ARDUINO UNO | HC-SR04 | SERVO SCANNER",
       width/2, 88);

}

// Radar background
void drawRadar() {

  pushStyle();

  stroke(0, 100, 65);
  strokeWeight(1);
  noFill();

  // Distance circles
  for (int i = 1; i <= 5; i++) {

    float r = radarRadius * i / 5.0;

    arc(
      centerX-r,
      centerY-r,
      r*2,
      r*2,
      PI,
      TWO_PI
    );

    fill(0, 200, 110);
    textSize(11);
    textAlign(CENTER);

    text(
      i * 20 + " cm",
      centerX + r + 20,
      centerY - 5
    );

    noFill();
  }

  // Angle lines
  for (int a = 0; a <= 180; a += 30) {

    float rad = radians(a);

    float x = centerX - cos(rad) * radarRadius;
    float y = centerY - sin(rad) * radarRadius;

    line(centerX, centerY, x, y);

    fill(0, 255, 130);
    textSize(12);

    float tx = centerX - cos(rad) * (radarRadius + 25);
    float ty = centerY - sin(rad) * (radarRadius + 25);

    text(a + "°", tx, ty);

    noFill();
  }

  // Radar origin
  fill(0, 255, 120);
  noStroke();
  ellipse(centerX, centerY, 9, 9);

  popStyle();

}

// Moving scan line
void drawScanLine() {

  float rad = radians(currentAngle);

  float x = centerX - cos(rad) * radarRadius;
  float y = centerY - sin(rad) * radarRadius;

  if (objectDetected) {

    stroke(255, 40, 40);
    strokeWeight(3);

  } else {

    stroke(0, 255, 110);
    strokeWeight(2);

  }

  line(centerX, centerY, x, y);

  noStroke();

  if (objectDetected) {
    fill(255, 30, 30, 80);
  } else {
    fill(0, 255, 100, 35);
  }

  ellipse(x, y, 15, 15);

}

// Detected objects
void drawDetectedObjects() {

  for (int a = 0; a <= 180; a++) {

    if (!echoValid[a]) continue;

    float r = map(
      echoDistance[a],
      0,
      maxDistance,
      0,
      radarRadius
    );

    float rad = radians(a);

    float x = centerX - cos(rad) * r;
    float y = centerY - sin(rad) * r;

    noStroke();

    if (echoDistance[a] <= 20) {

      fill(255, 35, 35);
      ellipse(x, y, 13, 13);

    } else {

      fill(0, 255, 130);
      ellipse(x, y, 7, 7);

    }
  }

}

// Information panel
void drawInformation() {

  int panelX = 35;
  int panelY = 115;

  fill(5, 25, 23);
  stroke(0, 120, 75);

  rect(panelX, panelY, 205, 180, 12);

  fill(0, 255, 140);
  textAlign(LEFT);
  textSize(15);

  text("RADAR DATA", panelX+15, panelY+28);
  stroke(0, 100, 65);
  line(panelX+12, panelY+42,
       panelX+190, panelY+42);

  fill(180, 220, 195);
  textSize(13);

  text("ANGLE:", panelX+15, panelY+70);

  fill(0, 255, 130);
  textSize(22);

  text(currentAngle + "°", panelX+15, panelY+98);

  fill(180, 220, 195);
  textSize(13);

  text("DISTANCE:", panelX+15, panelY+128);

  fill(0, 255, 130);
  textSize(22);

  if (currentDistance < 999) {
    text(nf(currentDistance, 0, 1) + " cm",
         panelX+15, panelY+155);
  } else {
    text("-- cm", panelX+15, panelY+155);
  }

}

// Status panel
void drawFooter() {

  int boxX = width-260;
  int boxY = 120;

  fill(5, 25, 23);
  stroke(0, 120, 75);

  rect(boxX, boxY, 220, 125, 12);

  textAlign(LEFT);
  textSize(14);

  fill(0, 255, 130);
  text("SYSTEM STATUS", boxX+15, boxY+28);

  if (objectDetected) {

    fill(255, 40, 40);
    textSize(19);

    text("OBJECT DETECTED!", boxX+15, boxY+65);

    fill(255, 100, 100);
    textSize(12);

    text("RADAR PAUSED", boxX+15, boxY+95);

  } else {

    fill(0, 255, 130);
    textSize(19);

    text("SCANNING...", boxX+15, boxY+65);

    fill(120, 220, 160);
    textSize(12);

    text("SYSTEM ACTIVE", boxX+15, boxY+95);

  }

}

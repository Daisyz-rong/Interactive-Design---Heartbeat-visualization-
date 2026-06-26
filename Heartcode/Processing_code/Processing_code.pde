import processing.serial.*;

Serial myPort;
int heartRate = 70;
ArrayList<Particle> particles;
float p, incr = 0.027;

void setup() {
  size(1000, 1000);
  background(0);
  particles = new ArrayList<Particle>();
  
  println(Serial.list());
  String portName = Serial.list()[0];
  myPort = new Serial(this, portName, 9600);
  myPort.bufferUntil('\n');
}

void draw() {
  noStroke();
  fill(0, 20);
  rect(0, 0, width, height);
  
  p = sin(frameCount * 0.01) * 5.05;
  incr = map(heartRate, 50, 120, 0.0014, 0.05);
  
  for (int i = 0; i < 20; i++) {
    particles.add(new Particle());
  }

  for (int i = particles.size()-1; i >= 0; i--) {
    Particle pt = particles.get(i);
    pt.update();
    pt.display();
    if (pt.isDead()) {
      particles.remove(i);
    }
  }
}

void serialEvent(Serial p) {
  String data = p.readStringUntil('\n');
  if (data != null) {
    data = trim(data);
    if (data.indexOf("Heart Rate:") != -1) {
      String numStr = data.substring(data.indexOf(":") + 1);
      heartRate = int(trim(numStr));
    } else {
      heartRate = int(data);
    }
    println("Received heartRate: " + heartRate);
  }
}

class Particle {
  float t;
  float lifespan;
  float cx, cy;

  Particle() {
    t = random(-2, 2);
    lifespan = 255;
    cx = random(width);
    cy = random(height);
  }

  void update() {
    t += incr;
    lifespan -= 2;
  }

  void display() {
    float dx = 100 * sin(p * t / 2) / pow(sin(t) + 0.0001, 2);
    float dy = 100 * cos(t) * pow(cos(p * t), 4);
    
    noStroke();
    float factor = map(heartRate, 50, 120, 0, 1);
    color lowColor = color(0, 0, 255);
    color highColor = color(255, 0, 0);
    color particleColor = lerpColor(lowColor, highColor, factor);
    fill(red(particleColor), green(particleColor), blue(particleColor), lifespan);
    
    rect(cx + dx, cy + dy, 3, 3);
  }

  boolean isDead() {
    return lifespan <= 0;
  }
}

const int HEART_RATE_PIN = A0; 
const int BUZZER = 8;
const int RED = 9, GREEN = 10, YELLOW = 11;

void setup() {
  Serial.begin(9600);
  pinMode(RED, OUTPUT);
  pinMode(GREEN, OUTPUT);
  pinMode(YELLOW, OUTPUT);
  pinMode(BUZZER, OUTPUT);
  pinMode(HEART_RATE_PIN, INPUT);
}

void loop() {
  int heartRate = analogRead(HEART_RATE_PIN);  

  Serial.print("Heart Rate: ");
  Serial.println(heartRate);  

  if (heartRate < 60) {
    digitalWrite(GREEN, HIGH);
    digitalWrite(YELLOW, LOW);
    digitalWrite(RED, LOW);
    noTone(BUZZER);
  } else if (heartRate <= 90) {
    digitalWrite(YELLOW, HIGH);
    digitalWrite(GREEN, LOW);
    digitalWrite(RED, LOW);
    noTone(BUZZER);
  } else {
    digitalWrite(RED, HIGH);
    digitalWrite(GREEN, LOW);
    digitalWrite(YELLOW, LOW);
    tone(BUZZER, 1000); 
  }

  delay(500); 
}


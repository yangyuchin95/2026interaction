//week11_1_arduino_joystick_analogRead_A0_A1_tone
void setup() {

}

void loop() {
  int x = analogRead(A0); //讀入x座標
  int y = analogRead(A1); //讀入y座標
  tone(8, x); //會把x的值很吵的輸出
}

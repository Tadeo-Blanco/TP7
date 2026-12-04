import processing.serial.*; //biblioteca necesaria para comunicarse
Serial puerto; 
int[] entradas = {0, 0};
int[] salidas = {0, 0};
int i;
int tiempoClic[] = {0, 0};
void setup(){
  size(1000,600);
  println(Serial.list());
  puerto = new Serial(this, Serial.list()[0], 9600); //selecciona el puerto
    puerto.bufferUntil('\n');
}
void draw(){
background(255);
   fill(0,0,230); 
  stroke(0);
  rect(150, 150, 200, 50);
  fill(230,0,0); 
  stroke(0);
  rect(150, 300, 200, 50);
  textSize(30);
  fill(0);
  text("Entradas", 175, 185);
  text("Salidas", 175, 335);
  for(i=0; i<2; i++){
  noFill();
  stroke(0);
  rect(450+i*150, 150, 100, 50);
  if (salidas[i] == 1) {
  fill(230, 0, 0);
  } else {
  fill(255);
  }
  circle(500+i*150, 325, 75);
  fill(0);
  text("L"+ (i+1),485+i*150, 335);
  }
  for (int i = 0; i < 2; i++) {
    if (millis() - tiempoClic[i] < 1000 || entradas[i] == 1) {
      fill(0, 0, 230);
       
    } else {
      fill(255);
    }

    stroke(0);
    rect(450+i*150, 150, 100, 50);
    fill(0); 
    text("E" + (i+1), 470+i*150, 185);
  }
}

void mousePressed() {
  for (int i = 0; i < 2; i++) {
    int x = 450 + i*150;
    int y = 150;

    if (mouseX >= x && mouseX <= x+100 && mouseY >= y && mouseY <= y+50) {
         tiempoClic[i] = millis();
          salidas[i] = 1 -salidas[i];

      puerto.write("L," + i + "," + salidas[i] + "\n");
    }
  }
}
void serialEvent(Serial puerto) {
  String mensaje = puerto.readStringUntil('\n');

  if (mensaje != null) {
    mensaje = trim(mensaje);

    String[] datos = split(mensaje, ',');

    if (datos.length == 6 && datos[0].equals("E") && datos[3].equals("L")) {
      entradas[0] = int(datos[1]);
      entradas[1] = int(datos[2]);

      salidas[0] = int(datos[4]);
      salidas[1] = int(datos[5]);
    }
  }
}

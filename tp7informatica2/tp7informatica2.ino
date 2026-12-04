int boton1 = LOW;
int boton2 = LOW;

int estadoanterior1 = LOW;
int estadoanterior2 = LOW;

int estadoled1 = LOW;
int estadoled2 = LOW;

void setup()
{
  Serial.begin(9600);

  pinMode(2, INPUT);
  pinMode(10, OUTPUT);
  pinMode(3, INPUT);
  pinMode(11, OUTPUT);
}

void loop()
{
  boton1 = digitalRead(2);
  boton2 = digitalRead(3);

  // controlar los led coon los pulsadores

  if (boton1 == HIGH && estadoanterior1 == LOW) {
    estadoled1 = !estadoled1;
    digitalWrite(10, estadoled1);
  }

  if (boton2 == HIGH && estadoanterior2 == LOW) {
    estadoled2 = !estadoled2;
    digitalWrite(11, estadoled2);
  }

  estadoanterior1 = boton1;
  estadoanterior2 = boton2;


  // processing recibe

  if (Serial.available() > 0) {
    String mensaje = Serial.readStringUntil('\n');

    int coma = mensaje.indexOf(',');

    if (coma != -1) {
      int numero = mensaje.substring(coma + 1, coma + 2).toInt();
      int estado = mensaje.substring(coma + 3).toInt();

      if (mensaje.startsWith("L")) {
        if (numero == 0) {
          estadoled1 = estado;
          digitalWrite(10, estadoled1);
        }

        if (numero == 1) {
          estadoled2 = estado;
          digitalWrite(11, estadoled2);
        }
      }
    }
  }


  // enviar datos a processing

Serial.print("E,");
Serial.print(boton1 == HIGH ? 1 : 0);
Serial.print(",");
Serial.print(boton2 == HIGH ? 1 : 0);

Serial.print(",L,");
Serial.print(estadoled1);
Serial.print(",");
Serial.println(estadoled2);

  delay(100);
}

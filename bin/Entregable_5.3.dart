class Clima {
  // Propiedad privada
  double _temperatura;

  // Constructor
  Clima(this._temperatura);

  // Getter
  double get temperatura => _temperatura;

  // Setter con validación (-20 °C a 50 °C)
  set temperatura(double valor) {
    if (valor >= -20 && valor <= 50) {
      _temperatura = valor;
    } else {
      print("Temperatura no válida.");
    }
  }

  // Método para mostrar el estado del clima
  void mostrarEstado() {
    if (_temperatura < 10) {
      print("Hace frío.");
    } else if (_temperatura >= 10 && _temperatura <= 24) {
      print("Temperatura agradable.");
    } else {
      print("Hace calor.");
    }
  }
}

void main() {
  // 1. Crear objeto Clima con temperatura inicial de 18 °C
  Clima clima = Clima(18);

  // 2. Mostrar la temperatura
  print("Temperatura actual: ${clima.temperatura} °C");

  // 3. Mostrar el estado
  clima.mostrarEstado();

  // 4. Cambiar la temperatura a 28 °C usando el setter
  clima.temperatura = 28;

  // 5. Mostrar nuevamente la temperatura y el estado
  print("\nTemperatura actualizada: ${clima.temperatura} °C");
  clima.mostrarEstado();

  // 6. Intentar establecer una temperatura de 60 °C
  print("\nIntentando establecer 60 °C...");
  clima.temperatura = 60;
  print("Temperatura conservada: ${clima.temperatura} °C");
}
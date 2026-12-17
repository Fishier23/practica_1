import 'dart:io';

class Producto {
  // Propiedades
  String nombre;
  double precio;

  // Constructor
  Producto(this.nombre, this.precio);

  // Método que calcula y retorna el precio final
  double calcularPrecioFinal() {
    if (precio >= 100) {
      double descuento = precio * 0.10;
      return precio - descuento;
    } else {
      return precio;
    }
  }

  // Método para mostrar la información detallada
  void mostrarInformacion() {
    double descuento = precio >= 100 ? precio * 0.10 : 0.0;
    double precioFinal = calcularPrecioFinal();

    print("--- RESUMEN DEL PRODUCTO ---");
    print("Nombre: $nombre");
    print("Precio original: S/ $precio");
    print("Descuento: S/ $descuento");
    print("Precio final: S/ $precioFinal");
  }
}

void main() {
  print("Ingrese el nombre del producto:");
  String nombre = stdin.readLineSync()!;

  print("Ingrese el precio del producto (S/):");
  double precio = double.parse(stdin.readLineSync()!);

  Producto producto = Producto(nombre, precio);
  producto.mostrarInformacion();
}
import 'dart:io';

void main() {
  // 1. Solicitar primer nombre y primer apellido
  print("Ingrese su primer nombre:");
  String nombre = stdin.readLineSync()!;

  print("Ingrese su primer apellido:");
  String apellido = stdin.readLineSync()!;

  // 2. Unir en minúsculas para formar el correo institucional
  String correo = "${nombre.toLowerCase()}.${apellido.toLowerCase()}@instituto.edu.pe";

  // 3. Obtener la longitud total de caracteres del nombre completo
  String nombreCompleto = "$nombre $apellido";
  int longitud = nombreCompleto.length;

  // 4. Mostrar los resultados en consola
  print("Correo institucional generado: $correo");
  print("Longitud total de caracteres de '$nombreCompleto': $longitud");
}
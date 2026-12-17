import 'dart:io';

void main() {
  // 1. Solicitar datos por teclado
  print("Ingrese su nombre de usuario:");
  String usuario = stdin.readLineSync()!;

  print("Ingrese su contraseña:");
  String contrasena = stdin.readLineSync()!;

  print("¿La cuenta está activa? (si/no):");
  String cuentaActiva = stdin.readLineSync()!;

  // 2. Verificar que las tres condiciones se cumplan con if / else y &&
  if (usuario == "estudiante" && contrasena == "12345" && cuentaActiva.toLowerCase() == "si") {
    print("Acceso permitido. Bienvenido al sistema.");
  } else {
    print("Acceso denegado. Verifique sus datos.");
  }
}
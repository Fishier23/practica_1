import 'dart:io';

void main() {
  print('Ingrese su usuario:');
  String? usuario = stdin.readLineSync();

  print('Ingrese su contraseña:');
  String? contrasena = stdin.readLineSync();

  print('¿Su cuenta esta activa? (si/no):');
  String? cuentaActiva = stdin.readLineSync();

  if (usuario == 'estudiante') {
    if (contrasena == '12345') {
      if (cuentaActiva == 'si') {
        print('Acceso permitido. Bienvenido al sistema.');
      }
      else {
        print('Acceso denegado. Verifique sus datos.');
      }
    }
    else {
      print('Acceso denegado. Verifique sus datos.');
    }
  }
  else {
    print('Acceso denegado. Verifique sus datos.');
  }
  }
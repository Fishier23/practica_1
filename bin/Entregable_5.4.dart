import 'dart:io';

class Curso {
  // Propiedades
  String nombreCurso;
  String docente;
  List<double> calificaciones = [];

  // Constructor
  Curso(this.nombreCurso, this.docente);

  // Método para agregar una calificación
  void agregarCalificacion(double nota) {
    calificaciones.add(nota);
  }

  // Método para calcular el promedio
  double calcularPromedio() {
    double suma = 0;
    for (double nota in calificaciones) {
      suma += nota;
    }
    return suma / calificaciones.length;
  }

  // Método para obtener la calificación más alta
  double obtenerCalificacionMasAlta() {
    double max = calificaciones[0];
    for (double nota in calificaciones) {
      if (nota > max) {
        max = nota;
      }
    }
    return max;
  }

  // Método para determinar el estado final según las reglas del enunciado
  String determinarEstadoFinal() {
    double promedio = calcularPromedio();
    if (promedio < 13) {
      return "Desaprobado.";
    } else if (promedio < 16) {
      return "Aprobado.";
    } else if (promedio < 19) {
      return "Aprobado - Buen rendimiento.";
    } else {
      return "Aprobado - Excelente.";
    }
  }
}

void main() {
  print("Ingrese el nombre del curso:");
  String nombreCurso = stdin.readLineSync()!;

  print("Ingrese el nombre del docente:");
  String docente = stdin.readLineSync()!;

  Curso curso = Curso(nombreCurso, docente);

  // Solicitar 5 calificaciones validadas entre 0 y 20
  for (int i = 1; i <= 5; i++) {
    double nota;
    do {
      print("Ingrese la calificación $i (entre 0 y 20):");
      nota = double.parse(stdin.readLineSync()!);
      if (nota < 0 || nota > 20) {
        print("Calificación no válida. Debe estar entre 0 y 20.");
      }
    } while (nota < 0 || nota > 20);

    curso.agregarCalificacion(nota);
  }

  // Mostrar resultados finales
  print("===== REPORTE DEL CURSO =====");
  print("Nombre del curso: ${curso.nombreCurso}");
  print("Docente: ${curso.docente}");
  print("Calificaciones: ${curso.calificaciones}");
  print("Promedio: ${curso.calcularPromedio()}");
  print("Calificación más alta: ${curso.obtenerCalificacionMasAlta()}");
  print("Estado final: ${curso.determinarEstadoFinal()}");
}
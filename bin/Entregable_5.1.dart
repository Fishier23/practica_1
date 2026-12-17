class Pelicula {
  // Propiedades
  String titulo;
  String director;
  int duracion;

  // Constructor
  Pelicula(this.titulo, this.director, this.duracion);

  // Método para mostrar la información
  void mostrarInformacion() {
    print("Título: $titulo");
    print("Director: $director");
    print("Duración: $duracion minutos");
    print("-----------------------------");
  }
}

void main() {
  // Crear dos objetos de la clase Pelicula
  Pelicula pelicula1 = Pelicula("Inception", "Christopher Nolan", 148);
  Pelicula pelicula2 = Pelicula("El Padrino", "Francis Ford Coppola", 175);

  pelicula1.mostrarInformacion();
  pelicula2.mostrarInformacion();
}
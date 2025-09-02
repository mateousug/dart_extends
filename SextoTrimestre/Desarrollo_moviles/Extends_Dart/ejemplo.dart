// Nuestra clase base o superclase
abstract class Animal {
  String nombre;
  int edad;

  Animal(this.nombre, this.edad);

  // Un método que todas las subclases deben implementar
  void hacerSonido();
}

// Subclase que hereda de Animal
class Perro extends Animal {
  String raza;

  Perro(String nombre, int edad, this.raza) : super(nombre, edad);

  // Sobrescribimos el método del padre
  @override
  void hacerSonido() {
    print('El perro $nombre hace ¡guau!');
  }
}

// Subclase Gato, con el método sobrescrito
class Gato extends Animal {
  Gato(String nombre, int edad) : super(nombre, edad);

  // Sobrescribimos el método del padre
  @override
  void hacerSonido() {
    print('El gato $nombre hace ¡miau!');
  }
}

void main() {
  var miPerro = Perro('Fido', 5, 'Golden Retriever');
  var miGato = Gato('Michi', 3);

  miPerro.hacerSonido();
  miGato.hacerSonido();
}
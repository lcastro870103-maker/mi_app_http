class Pokemon {
  final String nombre;
  final String imagen;

  Pokemon({
    required this.nombre,
    required this.imagen,
  });

  factory Pokemon.fromJson(Map<String, dynamic> json) {
    return Pokemon(
      nombre: json['name'],
      imagen: json['sprites']['front_default'],
    );
  }
}
class Pokemon {
  final String name;
  final String imageUrl;
  final int height;
  final int weight;
  final List<String> types;

  Pokemon({
    required this.name,
    required this.imageUrl,
    required this.height,
    required this.weight,
    required this.types,
  });

  factory Pokemon.fromJson(Map<String, dynamic> json) {
    var typesList = (json['types'] as List)
        .map((typeSlot) => typeSlot['type']['name'] as String)
        .toList();

    return Pokemon(
      name: json['name'],
      imageUrl:
          json['sprites']['other']['official-artwork']['front_default'] ??
          json['sprites']['front_default'],
      height: json['height'],
      weight: json['weight'],
      types: typesList,
    );
  }
}

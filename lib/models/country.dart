class Country {
  final String name;
  final String code;
  final String flag;
  final String capital;
  final String population;
  final String superficie;
  final String langues;

  Country({
    required this.name,
    required this.code,
    required this.flag,
    required this.capital,
    required this.population,
    required this.superficie,
    required this.langues,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      name: json['nom'] ?? '',
      code: json['code'] ?? '',
      flag: json['flag'] ?? '',
      capital: json['capitale'] ?? '',
      population: json['population'] ?? '',
      superficie: json['superficie'] ?? '',
      langues: json['langues'] ?? '',
    );
  }
}

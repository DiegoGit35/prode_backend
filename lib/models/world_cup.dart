class WorldCup {
  final String id;
  final String name;
  final int year;
  final String? hostCountry;

  WorldCup({
    required this.id,
    required this.name,
    required this.year,
    this.hostCountry,
  });

  factory WorldCup.fromMap(Map<String, Object?> map) {
    return WorldCup(
      id: map['id'] as String,
      name: map['name'] as String,
      year: map['year'] as int,
      hostCountry: map['host_country'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'year': year, 'hostCountry': hostCountry};
  }
}

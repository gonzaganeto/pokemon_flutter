class PokemonModel {
  final int count;
  final String? next;
  final String? previous;
  final List<PokemonResultModel> results;

  PokemonModel({
    required this.count,
    required this.next,
    required this.previous,
    required this.results,
  });

  factory PokemonModel.fromJson(Map<String, dynamic> json) {
    return PokemonModel(
      count: json['count'],
      next: json['next'],
      previous: json['previous'],
      results: (json['results'] as List).map((e) => PokemonResultModel.fromJson(e)).toList(),
    );
  }
}

class PokemonResultModel {
  final String name;
  final String url;

  PokemonResultModel({required this.name, required this.url});

  factory PokemonResultModel.fromJson(Map<String, dynamic> json) {
    return PokemonResultModel(name: json['name'], url: json['url']);
  }
}

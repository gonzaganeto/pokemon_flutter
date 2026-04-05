import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_test/features/pokemon/data/datasource/pokemon_remote_datasource.dart';

import '../../domain/entities/pokemon.dart';
import '../../domain/repositories/pokemon_repository.dart';

final pokemonRepositoryProvider = Provider<PokemonRepository>((ref) {
  final datasource = ref.watch(pokemonRemoteDataSourceProvider);
  return PokemonRepositoryImpl(datasource);
});

class PokemonRepositoryImpl implements PokemonRepository {
  final PokemonRemoteDataSource datasource;

  PokemonRepositoryImpl(this.datasource);

  @override
  Future<List<Pokemon>> getPokemons() async {
    final response = await datasource.getPokemons();
    return response.results.map((e) => Pokemon(name: e.name, url: e.url)).toList();
  }

  @override
  Future<Pokemon> getPokemonDetail(String url) async {
    final response = await datasource.getPokemonDetail(url);
    return Pokemon(name: response['name'], url: url);
  }
}

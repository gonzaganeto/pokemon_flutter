import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_test/features/pokemon/domain/repositories/pokemon_repository_impl.dart';

import '../entities/pokemon.dart';
import '../repositories/pokemon_repository.dart';

final getPokemonDetailProvider = Provider<GetPokemonDetail>((ref) {
  final repository = ref.watch(pokemonRepositoryProvider);
  return GetPokemonDetail(repository);
});

class GetPokemonDetail {
  final PokemonRepository repository;

  GetPokemonDetail(this.repository);

  Future<Pokemon> call(String url) {
    return repository.getPokemonDetail(url);
  }
}

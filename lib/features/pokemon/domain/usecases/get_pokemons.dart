import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_test/features/pokemon/domain/repositories/pokemon_repository_impl.dart';

import '../entities/pokemon.dart';
import '../repositories/pokemon_repository.dart';

final getPokemonsProvider = Provider<GetPokemons>((ref) {
  final repository = ref.watch(pokemonRepositoryProvider);
  return GetPokemons(repository);
});

class GetPokemons {
  final PokemonRepository repository;

  GetPokemons(this.repository);

  Future<List<Pokemon>> call() {
    return repository.getPokemons();
  }
}

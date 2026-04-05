import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/pokemon.dart';
import '../../domain/usecases/get_pokemons.dart';

final pokemonListProvider = FutureProvider<List<Pokemon>>((ref) async {
  final getPokemons = ref.watch(getPokemonsProvider);
  return getPokemons();
});

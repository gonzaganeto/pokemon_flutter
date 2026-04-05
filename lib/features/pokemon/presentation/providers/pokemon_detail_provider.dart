import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_test/features/pokemon/domain/usecases/get_pokemon_detail.dart';

import '../../domain/entities/pokemon.dart';

final pokemonDetailProvider = FutureProvider.family<Pokemon, String>((ref, url) async {
  final getPokemonDetail = ref.watch(getPokemonDetailProvider);

  return getPokemonDetail(url);
});

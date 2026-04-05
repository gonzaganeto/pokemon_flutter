import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_test/features/pokemon/data/model/pokemon_model.dart';

import '../../../../core/network/dio_provider.dart';

final pokemonRemoteDataSourceProvider = Provider<PokemonRemoteDataSource>((ref) {
  final dio = ref.watch(dioProvider);
  return PokemonRemoteDataSource(dio);
});

class PokemonRemoteDataSource {
  final Dio dio;

  PokemonRemoteDataSource(this.dio);

  Future<PokemonModel> getPokemons() async {
    final response = await dio.get('pokemon');
    return PokemonModel.fromJson(response.data);
  }

  Future<Map<String, dynamic>> getPokemonDetail(String url) async {
    final response = await dio.get(url);
    return response.data;
  }
}

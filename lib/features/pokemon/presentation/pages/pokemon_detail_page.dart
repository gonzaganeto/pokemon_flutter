import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/pokemon_detail_provider.dart';

class PokemonDetailPage extends ConsumerWidget {
  final String url;

  const PokemonDetailPage({super.key, required this.url});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pokemonAsync = ref.watch(pokemonDetailProvider(url));

    return Scaffold(
      appBar: AppBar(title: const Text('Detalhe')),
      body: pokemonAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Erro: $error')),
        data: (pokemon) {
          // A API retorna a imagem dentro de sprites.front_default
          final imageUrl = _extractImageUrl(pokemon.url);

          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (imageUrl != null) Image.network(imageUrl, height: 150),
                const SizedBox(height: 16),
                Text(pokemon.name, style: const TextStyle(fontSize: 20)),
              ],
            ),
          );
        },
      ),
    );
  }

  String? _extractImageUrl(String url) {
    // extrai o ID da URL: https://pokeapi.co/api/v2/pokemon/1/
    final id = url.split('/').where((e) => e.isNotEmpty).last;

    return 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$id.png';
  }
}

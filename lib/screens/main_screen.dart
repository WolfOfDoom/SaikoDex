import 'package:flutter/material.dart';
import 'package:saikotilin/services/api_service.dart';
import 'package:saikotilin/models/pokemon.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // Controlador para leer lo que el usuario escribe
  final TextEditingController _controller = TextEditingController();

  // Variable para guardar el futuro de la petición
  Future<Pokemon>? _pokemonFuture;

  // Función que dispara la búsqueda
  void _searchPokemon() {
    if (_controller.text.trim().isNotEmpty) {
      setState(() {
        // La PokeAPI acepta tanto el nombre como el ID en minúsculas
        _pokemonFuture = ApiService().getPokemonByNameOrId(
          _controller.text.trim().toLowerCase(),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Saiko Tilin'), // Nombre estilizado
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            const SizedBox(height: 10),
            // --- BUSCADOR ---
            TextField(
              controller: _controller,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                labelText: 'Busca un Pokémon (Nombre o ID)',
                hintText: 'Ej: Darkrai o 491',
                prefixIcon: const Icon(Icons.catching_pokemon),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search, color: Colors.amber),
                  onPressed: _searchPokemon,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onSubmitted: (_) => _searchPokemon(),
            ),

            const SizedBox(height: 20),

            // --- RESULTADOS ---
            Expanded(
              child: _pokemonFuture == null
                  ? const Center(
                      child: Text(
                        '¡Haz una búsqueda para comenzar!',
                        style: TextStyle(color: Colors.white54),
                      ),
                    )
                  : FutureBuilder<Pokemon>(
                      future: _pokemonFuture,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        } else if (snapshot.hasError) {
                          return const Center(
                            child: Text(
                              'No se encontró el Pokémon 😢\nRevisa que esté bien escrito.',
                              textAlign: TextAlign.center,
                            ),
                          );
                        } else if (snapshot.hasData) {
                          final pokemon = snapshot.data!;
                          return _buildPokemonInfo(pokemon);
                        }
                        return const SizedBox();
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPokemonInfo(Pokemon pokemon) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Column(
        children: [
          // Imagen (Official Artwork)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(25),
            ),
            child: Image.network(
              pokemon.imageUrl,
              height: 280,
              fit: BoxFit.contain,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return const Center(child: CircularProgressIndicator());
              },
            ),
          ),

          const SizedBox(height: 20),

          // Nombre del Pokémon
          Text(
            pokemon.name.toUpperCase(),
            style: const TextStyle(
              fontSize: 36,
              fontWeight: FontWeight.bold,
              color: Colors.amberAccent,
              letterSpacing: 2,
            ),
          ),

          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: pokemon.types.map((type) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 5),
                child: Chip(
                  label: Text(
                    type.toUpperCase(),
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  backgroundColor: const Color.fromARGB(
                    255,
                    255,
                    40,
                    40,
                  ).withOpacity(0.7),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 25),

          Card(
            color: Colors.grey[900],
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStatColumn('ALTURA', '${pokemon.height / 10} m'),
                  _buildStatColumn('PESO', '${pokemon.weight / 10} kg'),
                ],
              ),
            ),
          ),

          const SizedBox(height: 30),
          const Text(
            'Información obtenida de PokeAPI vía HTTP',
            style: TextStyle(fontSize: 10, color: Colors.white24),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildStatColumn(String label, String value) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 12, color: Colors.amberAccent),
        ),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

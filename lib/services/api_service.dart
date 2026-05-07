import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:saikotilin/models/pokemon.dart';

class ApiService {
  Future<Pokemon> getPokemonByNameOrId(String input) async {
    final url = Uri.parse('https://pokeapi.co/api/v2/pokemon/$input');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        return Pokemon.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Pokémon no encontrado');
      }
    } catch (e) {
      throw Exception('Error de conexión o Pokémon inexistente');
    }
  }
}

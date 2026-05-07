import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/pokemon.dart';

class PokemonService {

  Future<Pokemon> obtenerPokemon(String nombre) async {

    final response = await http.get(
      Uri.parse('https://pokeapi.co/api/v2/pokemon/$nombre'),
    );

    if (response.statusCode == 200) {
      return Pokemon.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Error al obtener datos');
    }
  }
}
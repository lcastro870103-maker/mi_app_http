import 'package:flutter/material.dart';
import 'services/pokemon_service.dart';
import 'models/pokemon.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PokemonPage(),
    );
  }
}

class PokemonPage extends StatefulWidget {
  const PokemonPage({super.key});

  @override
  State<PokemonPage> createState() => _PokemonPageState();
}

class _PokemonPageState extends State<PokemonPage> {

  final PokemonService service = PokemonService();
  final TextEditingController controller = TextEditingController();

  Future<Pokemon>? pokemon;

  /// Lista sugerida
  final List<String> sugeridos = [
    "pikachu",
    "charizard",
    "bulbasaur",
    "squirtle",
    "mewtwo",
    "eevee"
  ];

  void buscarPokemon([String? nombre]) {
    setState(() {
      final texto = nombre ?? controller.text;
      controller.text = texto;
      pokemon = service.obtenerPokemon(texto.toLowerCase());
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Buscador Pokémon HTTP"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            /// 🔎 CAMPO BUSCADOR
            TextField(
              controller: controller,
              decoration: const InputDecoration(
                labelText: "Escribe un Pokémon",
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) => buscarPokemon(),
            ),

            const SizedBox(height: 15),

            /// TEXTO AYUDA
            const Text(
              "Pokémon sugeridos:",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            /// BOTONES SUGERIDOS
            Wrap(
              spacing: 8,
              children: sugeridos.map((poke) {
                return ActionChip(
                  label: Text(poke),
                  onPressed: () => buscarPokemon(poke),
                );
              }).toList(),
            ),

            const SizedBox(height: 15),

            ElevatedButton(
              onPressed: buscarPokemon,
              child: const Text("Buscar"),
            ),

            const SizedBox(height: 20),

            /// RESULTADO HTTP
            Expanded(
              child: Center(
                child: pokemon == null
                    ? const Text(
                        "Busca un Pokémon para comenzar",
                        style: TextStyle(fontSize: 18),
                      )
                    : FutureBuilder<Pokemon>(
                        future: pokemon,
                        builder: (context, snapshot) {

                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const CircularProgressIndicator();
                          }

                          if (snapshot.hasError) {
                            return const Text(
                              "Pokémon no encontrado",
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.red,
                              ),
                            );
                          }

                          final poke = snapshot.data!;

                          return Column(
                            mainAxisAlignment:
                                MainAxisAlignment.center,
                            children: [

                              Image.network(
                                poke.imagen,
                                height: 180,
                              ),

                              const SizedBox(height: 10),

                              Text(
                                poke.nombre.toUpperCase(),
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          );
                        },
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
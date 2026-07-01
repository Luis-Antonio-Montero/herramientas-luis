import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../widgets/common_widgets.dart';

class PokemonScreen extends StatefulWidget {
  const PokemonScreen({super.key});

  @override
  State<PokemonScreen> createState() => _PokemonScreenState();
}

class _PokemonScreenState extends State<PokemonScreen> {
  final _controller = TextEditingController();
  final _player = AudioPlayer();
  bool _loading = false;
  String? _error;
  Map<String, dynamic>? _pokemon;

  @override
  void dispose() {
    _player.dispose();
    _controller.dispose();
    super.dispose();
  }

  Future<void> _search() async {
    final name = _controller.text.trim();
    if (name.isEmpty) {
      setState(() => _error = 'Escribe el nombre de un Pokémon.');
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
      _pokemon = null;
    });
    try {
      final data = await ApiService.getPokemon(name);
      setState(() => _pokemon = data);
    } catch (e) {
      setState(() => _error = 'No se encontró el Pokémon: $e');
    } finally {
      setState(() => _loading = false);
    }
  }

  Future<void> _playCry() async {
    final cryUrl = _pokemon?['cries']?['latest'] as String?;
    if (cryUrl == null) return;
    try {
      await _player.play(UrlSource(cryUrl));
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('No se pudo reproducir el sonido: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final sprite = _pokemon?['sprites']?['front_default'] as String?;
    final baseExp = _pokemon?['base_experience'];
    final abilities = (_pokemon?['abilities'] as List?)
            ?.map((a) => a['ability']?['name'] as String? ?? '')
            .where((s) => s.isNotEmpty)
            .toList() ??
        [];

    return Scaffold(
      appBar: AppBar(title: const Text('Buscar Pokémon')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            controller: _controller,
            decoration: const InputDecoration(
              labelText: 'Nombre del Pokémon',
              hintText: 'Ej. pikachu',
              prefixIcon: Icon(Icons.catching_pokemon),
            ),
            textInputAction: TextInputAction.search,
            onSubmitted: (_) => _search(),
          ),
          const SizedBox(height: 16),
          LoadingButton(
            isLoading: _loading,
            label: 'Buscar Pokémon',
            onPressed: _search,
          ),
          if (_error != null) ErrorMessage(message: _error!),
          const SizedBox(height: 20),
          if (_pokemon != null)
            Card(
              elevation: 4,
              shape:
                  RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      (_pokemon!['name'] as String? ?? '').toUpperCase(),
                      style: const TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    if (sprite != null)
                      Image.network(sprite, height: 140,
                          errorBuilder: (_, __, ___) {
                        return const Icon(Icons.image_not_supported, size: 100);
                      }),
                    const SizedBox(height: 12),
                    Text('Experiencia base: ${baseExp ?? "—"}',
                        style: const TextStyle(fontSize: 16)),
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Habilidades:',
                          style: Theme.of(context).textTheme.titleMedium),
                    ),
                    Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: abilities
                          .map((a) => Chip(label: Text(a)))
                          .toList(),
                    ),
                    const SizedBox(height: 16),
                    FilledButton.icon(
                      onPressed: _playCry,
                      icon: const Icon(Icons.volume_up),
                      label: const Text('Reproducir sonido'),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';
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
      appBar: AppBar(title: const Text('Pokédex')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 30),
        children: [
          const ToolHeader(
            code: 'N.05 · POKEAPI',
            title: 'Ficha de Pokémon',
            subtitle:
                'Busca cualquier Pokémon y obtén su sprite, experiencia base, '
                'habilidades y su sonido característico.',
            accent: Color(0xFFEF5350),
          ),
          const SizedBox(height: 22),
          TextField(
            controller: _controller,
            style: const TextStyle(color: AppColors.textPrimary),
            decoration: const InputDecoration(
              labelText: 'Nombre del Pokémon',
              hintText: 'Ej. pikachu',
              prefixIcon: Icon(Icons.catching_pokemon_rounded),
            ),
            textInputAction: TextInputAction.search,
            onSubmitted: (_) => _search(),
          ),
          const SizedBox(height: 14),
          LoadingButton(
            isLoading: _loading,
            label: 'Buscar Pokémon',
            onPressed: _search,
          ),
          if (_error != null) ErrorMessage(message: _error!),
          const SizedBox(height: 26),
          if (_pokemon != null)
            SpecCard(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  CatalogTag(
                    code:
                        '#${(_pokemon!['id'] ?? '000').toString().padLeft(3, '0')}',
                    color: const Color(0xFFEF5350),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    (_pokemon!['name'] as String? ?? '').toUpperCase(),
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall
                        ?.copyWith(letterSpacing: .5),
                  ),
                  const SizedBox(height: 8),
                  if (sprite != null)
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceAlt,
                        shape: BoxShape.circle,
                      ),
                      child: Image.network(sprite, height: 130,
                          errorBuilder: (_, __, ___) {
                        return const Icon(Icons.image_not_supported_rounded,
                            size: 100, color: AppColors.textMuted);
                      }),
                    ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      const Icon(Icons.bolt_rounded,
                          color: AppColors.amber, size: 20),
                      const SizedBox(width: 8),
                      Text('Experiencia base: ${baseExp ?? "—"}',
                          style: const TextStyle(fontSize: 15)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text('HABILIDADES',
                        style: AppTheme.tagFont.copyWith(
                            fontSize: 12, color: AppColors.textMuted)),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: abilities
                        .map((a) => Chip(label: Text(a)))
                        .toList(),
                  ),
                  const SizedBox(height: 20),
                  LoadingButton(
                    isLoading: false,
                    label: 'Reproducir sonido',
                    onPressed: _playCry,
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

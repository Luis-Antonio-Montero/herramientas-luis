import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class AgeScreen extends StatefulWidget {
  const AgeScreen({super.key});

  @override
  State<AgeScreen> createState() => _AgeScreenState();
}

class _AgeScreenState extends State<AgeScreen> {
  final _controller = TextEditingController();
  bool _loading = false;
  String? _error;
  Map<String, dynamic>? _result;

  Future<void> _search() async {
    final name = _controller.text.trim();
    if (name.isEmpty) {
      setState(() => _error = 'Escribe un nombre primero.');
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
      _result = null;
    });
    try {
      final data = await ApiService.getAge(name);
      setState(() => _result = data);
    } catch (e) {
      setState(() => _error = 'No se pudo obtener el resultado: $e');
    } finally {
      setState(() => _loading = false);
    }
  }

  ({String label, IconData icon, Color color}) _categorize(int? age) {
    if (age == null) {
      return (
        label: 'DESCONOCIDO',
        icon: Icons.help_outline_rounded,
        color: AppColors.textMuted,
      );
    }
    if (age < 18) {
      return (
        label: 'JOVEN',
        icon: Icons.emoji_emotions_rounded,
        color: AppColors.teal,
      );
    } else if (age < 60) {
      return (
        label: 'ADULTO',
        icon: Icons.work_rounded,
        color: AppColors.amber,
      );
    } else {
      return (
        label: 'ANCIANO',
        icon: Icons.elderly_rounded,
        color: const Color(0xFFB08BFF),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final age = _result?['age'] as int?;
    final cat = _categorize(age);

    return Scaffold(
      appBar: AppBar(title: const Text('Edad')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 30),
        children: [
          const ToolHeader(
            code: 'N.02 · AGIFY.IO',
            title: 'Estimador de edad',
            subtitle:
                'A partir de un nombre, la API calcula la edad más probable y '
                'la clasifica por etapa de vida.',
            accent: AppColors.teal,
          ),
          const SizedBox(height: 22),
          TextField(
            controller: _controller,
            style: const TextStyle(color: AppColors.textPrimary),
            decoration: const InputDecoration(
              labelText: 'Nombre de la persona',
              hintText: 'Ej. Meelad',
              prefixIcon: Icon(Icons.person_outline),
            ),
            textInputAction: TextInputAction.search,
            onSubmitted: (_) => _search(),
          ),
          const SizedBox(height: 14),
          LoadingButton(
            isLoading: _loading,
            label: 'Predecir edad',
            onPressed: _search,
          ),
          if (_error != null) ErrorMessage(message: _error!),
          const SizedBox(height: 26),
          if (_result != null)
            SpecCard(
              padding: const EdgeInsets.all(26),
              child: Column(
                children: [
                  Text(
                    (_result!['name'] ?? '').toString().toUpperCase(),
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall
                        ?.copyWith(letterSpacing: .5),
                  ),
                  const SizedBox(height: 18),
                  Container(
                    width: 110,
                    height: 110,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: cat.color.withOpacity(.12),
                      border:
                          Border.all(color: cat.color.withOpacity(.5), width: 1.4),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(cat.icon, size: 34, color: cat.color),
                        const SizedBox(height: 4),
                        Text(
                          age != null ? '$age' : '—',
                          style: AppTheme.tagFont
                              .copyWith(fontSize: 22, color: cat.color),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  CatalogTag(code: cat.label, color: cat.color),
                  const SizedBox(height: 10),
                  Text(
                    age != null
                        ? 'Edad estimada: $age años'
                        : 'No fue posible estimar la edad',
                    style: const TextStyle(color: AppColors.textMuted),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

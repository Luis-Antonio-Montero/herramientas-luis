import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class GenderScreen extends StatefulWidget {
  const GenderScreen({super.key});

  @override
  State<GenderScreen> createState() => _GenderScreenState();
}

class _GenderScreenState extends State<GenderScreen> {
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
      final data = await ApiService.getGender(name);
      setState(() => _result = data);
    } catch (e) {
      setState(() => _error = 'No se pudo obtener el resultado: $e');
    } finally {
      setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final gender = _result?['gender'] as String?; // "male" | "female" | null
    final isMale = gender == 'male';
    final isFemale = gender == 'female';
    final accent = isMale
        ? AppColors.genderBlue
        : (isFemale ? AppColors.genderPink : AppColors.amber);

    return Scaffold(
      appBar: AppBar(title: const Text('Género')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 30),
        children: [
          const ToolHeader(
            code: 'N.01 · GENDERIZE.IO',
            title: 'Detector de género',
            subtitle:
                'Escribe un nombre y la API estima si es masculino o femenino, '
                'con su nivel de confianza.',
            accent: AppColors.genderPink,
          ),
          const SizedBox(height: 22),
          TextField(
            controller: _controller,
            style: const TextStyle(color: AppColors.textPrimary),
            decoration: const InputDecoration(
              labelText: 'Nombre de la persona',
              hintText: 'Ej. Irma',
              prefixIcon: Icon(Icons.person_outline),
            ),
            textInputAction: TextInputAction.search,
            onSubmitted: (_) => _search(),
          ),
          const SizedBox(height: 14),
          LoadingButton(
            isLoading: _loading,
            label: 'Predecir género',
            onPressed: _search,
          ),
          if (_error != null) ErrorMessage(message: _error!),
          const SizedBox(height: 26),
          if (_result != null) _buildResult(accent, gender, isMale, isFemale),
        ],
      ),
    );
  }

  Widget _buildResult(Color accent, String? gender, bool isMale, bool isFemale) {
    final probability = _result?['probability'];
    final probPct =
        probability is num ? (probability * 100).clamp(0, 100).toDouble() : null;

    IconData icon;
    String label;
    if (isMale) {
      icon = Icons.male_rounded;
      label = 'MASCULINO';
    } else if (isFemale) {
      icon = Icons.female_rounded;
      label = 'FEMENINO';
    } else {
      icon = Icons.help_outline_rounded;
      label = 'DESCONOCIDO';
    }

    return SpecCard(
      padding: const EdgeInsets.all(26),
      child: Column(
        children: [
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: accent.withOpacity(.12),
              border: Border.all(color: accent.withOpacity(.5), width: 1.4),
            ),
            child: Icon(icon, size: 52, color: accent),
          ),
          const SizedBox(height: 18),
          Text(
            (_result!['name'] ?? '').toString().toUpperCase(),
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(letterSpacing: .5),
          ),
          const SizedBox(height: 8),
          CatalogTag(code: label, color: accent),
          const SizedBox(height: 20),
          if (probPct != null) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: LinearProgressIndicator(
                value: probPct / 100,
                minHeight: 8,
                backgroundColor: AppColors.surfaceAlt,
                color: accent,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Confianza del modelo: ${probPct.toStringAsFixed(0)}%',
              style: const TextStyle(color: AppColors.textMuted),
            ),
          ] else
            const Text('Confianza no disponible',
                style: TextStyle(color: AppColors.textMuted)),
        ],
      ),
    );
  }
}

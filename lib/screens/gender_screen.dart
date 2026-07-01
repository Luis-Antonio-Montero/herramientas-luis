import 'package:flutter/material.dart';
import '../services/api_service.dart';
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
    final bgColor = isMale
        ? Colors.blue.shade100
        : (isFemale ? Colors.pink.shade100 : Colors.white);

    return Scaffold(
      appBar: AppBar(title: const Text('Predicción de género')),
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        color: bgColor,
        width: double.infinity,
        height: double.infinity,
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Nombre de la persona',
                hintText: 'Ej. Irma',
                prefixIcon: Icon(Icons.person_outline),
              ),
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => _search(),
            ),
            const SizedBox(height: 16),
            LoadingButton(
              isLoading: _loading,
              label: 'Predecir género',
              onPressed: _search,
            ),
            if (_error != null) ErrorMessage(message: _error!),
            const SizedBox(height: 30),
            if (_result != null) _buildResult(gender, isMale, isFemale),
          ],
        ),
      ),
    );
  }

  Widget _buildResult(String? gender, bool isMale, bool isFemale) {
    final probability = _result?['probability'];
    final probPct = probability is num
        ? '${(probability * 100).toStringAsFixed(0)}%'
        : '—';

    IconData icon;
    String label;
    Color color;
    if (isMale) {
      icon = Icons.male;
      label = 'Masculino';
      color = Colors.blue.shade700;
    } else if (isFemale) {
      icon = Icons.female;
      label = 'Femenino';
      color = Colors.pink.shade700;
    } else {
      icon = Icons.help_outline;
      label = 'Desconocido';
      color = Colors.grey;
    }

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Icon(icon, size: 90, color: color),
            const SizedBox(height: 12),
            Text(
              _result!['name'] ?? '',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(label,
                style: TextStyle(
                    fontSize: 18, color: color, fontWeight: FontWeight.w600)),
            const SizedBox(height: 6),
            Text('Confianza: $probPct'),
          ],
        ),
      ),
    );
  }
}

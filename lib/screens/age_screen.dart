import 'package:flutter/material.dart';
import '../services/api_service.dart';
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

  ({String label, IconData icon, Color color, String imageUrl}) _categorize(
      int? age) {
    if (age == null) {
      return (
        label: 'Desconocido',
        icon: Icons.help_outline,
        color: Colors.grey,
        imageUrl:
            'https://images.unsplash.com/photo-1502691876148-a84978e59af8?auto=format&fit=crop&w=500&q=60',
      );
    }
    if (age < 18) {
      return (
        label: 'Joven',
        icon: Icons.face,
        color: Colors.green,
        imageUrl:
            'https://images.unsplash.com/photo-1503457574465-52c1e5a2d3b8?auto=format&fit=crop&w=500&q=60',
      );
    } else if (age < 60) {
      return (
        label: 'Adulto',
        icon: Icons.person,
        color: Colors.blue,
        imageUrl:
            'https://images.unsplash.com/photo-1580489944761-15a19d654956?auto=format&fit=crop&w=500&q=60',
      );
    } else {
      return (
        label: 'Anciano',
        icon: Icons.elderly,
        color: Colors.brown,
        imageUrl:
            'https://images.unsplash.com/photo-1447875569463-2c1e5a1c3e2c?auto=format&fit=crop&w=500&q=60',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final age = _result?['age'] as int?;
    final cat = _categorize(age);

    return Scaffold(
      appBar: AppBar(title: const Text('Predicción de edad')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Nombre de la persona',
                hintText: 'Ej. Meelad',
                prefixIcon: Icon(Icons.person_outline),
              ),
              textInputAction: TextInputAction.search,
              onSubmitted: (_) => _search(),
            ),
            const SizedBox(height: 16),
            LoadingButton(
              isLoading: _loading,
              label: 'Predecir edad',
              onPressed: _search,
            ),
            if (_error != null) ErrorMessage(message: _error!),
            const SizedBox(height: 20),
            if (_result != null)
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    Image.network(
                      cat.imageUrl,
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        height: 180,
                        color: cat.color.withOpacity(.2),
                        child: Icon(cat.icon, size: 70, color: cat.color),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        children: [
                          Text(
                            _result!['name'] ?? '',
                            style: const TextStyle(
                                fontSize: 22, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          Icon(cat.icon, size: 50, color: cat.color),
                          const SizedBox(height: 8),
                          Text(
                            cat.label,
                            style: TextStyle(
                                fontSize: 20,
                                color: cat.color,
                                fontWeight: FontWeight.w600),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            age != null
                                ? 'Edad estimada: $age años'
                                : 'Edad estimada: desconocida',
                            style: const TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

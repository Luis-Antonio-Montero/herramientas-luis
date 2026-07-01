import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/api_service.dart';
import '../widgets/common_widgets.dart';

class UniversitiesScreen extends StatefulWidget {
  const UniversitiesScreen({super.key});

  @override
  State<UniversitiesScreen> createState() => _UniversitiesScreenState();
}

class _UniversitiesScreenState extends State<UniversitiesScreen> {
  final _controller = TextEditingController(text: 'Dominican Republic');
  bool _loading = false;
  String? _error;
  List<dynamic> _universities = [];

  Future<void> _search() async {
    final country = _controller.text.trim();
    if (country.isEmpty) {
      setState(() => _error = 'Escribe un país en inglés.');
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
      _universities = [];
    });
    try {
      final data = await ApiService.getUniversities(country);
      setState(() => _universities = data);
      if (data.isEmpty) {
        setState(() => _error = 'No se encontraron universidades para "$country".');
      }
    } catch (e) {
      setState(() => _error = 'No se pudo obtener el resultado: $e');
    } finally {
      setState(() => _loading = false);
    }
  }

  Future<void> _openUrl(String? url) async {
    if (url == null || url.isEmpty) return;
    final uri = Uri.tryParse(url);
    if (uri != null) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Universidades por país')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                TextField(
                  controller: _controller,
                  decoration: const InputDecoration(
                    labelText: 'País (en inglés)',
                    hintText: 'Ej. Dominican Republic',
                    prefixIcon: Icon(Icons.flag_outlined),
                  ),
                  textInputAction: TextInputAction.search,
                  onSubmitted: (_) => _search(),
                ),
                const SizedBox(height: 16),
                LoadingButton(
                  isLoading: _loading,
                  label: 'Buscar universidades',
                  onPressed: _search,
                ),
                if (_error != null) ErrorMessage(message: _error!),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _universities.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final uni = _universities[index] as Map<String, dynamic>;
                final domains = (uni['domains'] as List?)?.join(', ') ?? '—';
                final webPages = (uni['web_pages'] as List?) ?? [];
                final webPage = webPages.isNotEmpty ? webPages.first : null;

                return Card(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  child: ListTile(
                    leading:
                        const Icon(Icons.school, color: Colors.indigo, size: 32),
                    title: Text(
                      uni['name'] ?? 'Sin nombre',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('Dominio: $domains'),
                    trailing: webPage != null
                        ? IconButton(
                            icon: const Icon(Icons.open_in_new),
                            tooltip: 'Visitar sitio web',
                            onPressed: () => _openUrl(webPage as String?),
                          )
                        : null,
                    onTap: () => _openUrl(webPage as String?),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

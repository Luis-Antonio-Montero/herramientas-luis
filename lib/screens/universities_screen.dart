import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';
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
        setState(
            () => _error = 'No se encontraron universidades para "$country".');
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
      appBar: AppBar(title: const Text('Universidades')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 10),
            child: Column(
              children: [
                const ToolHeader(
                  code: 'N.03 · UNIVERSITIES API',
                  title: 'Directorio universitario',
                  subtitle:
                      'Escribe un país en inglés y verás sus universidades: '
                      'nombre, dominio y sitio web.',
                  accent: AppColors.amber,
                ),
                const SizedBox(height: 22),
                TextField(
                  controller: _controller,
                  style: const TextStyle(color: AppColors.textPrimary),
                  decoration: const InputDecoration(
                    labelText: 'País (en inglés)',
                    hintText: 'Ej. Dominican Republic',
                    prefixIcon: Icon(Icons.flag_outlined),
                  ),
                  textInputAction: TextInputAction.search,
                  onSubmitted: (_) => _search(),
                ),
                const SizedBox(height: 14),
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
              padding: const EdgeInsets.fromLTRB(20, 6, 20, 24),
              itemCount: _universities.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final uni = _universities[index] as Map<String, dynamic>;
                final domains = (uni['domains'] as List?)?.join(', ') ?? '—';
                final webPages = (uni['web_pages'] as List?) ?? [];
                final webPage = webPages.isNotEmpty ? webPages.first : null;

                return Material(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => _openUrl(webPage as String?),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: AppColors.stroke),
                      ),
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          Container(
                            width: 44,
                            height: 44,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: AppColors.amber.withOpacity(.12),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.school_rounded,
                                color: AppColors.amber, size: 22),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  uni['name'] ?? 'Sin nombre',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  domains,
                                  style: const TextStyle(
                                      color: AppColors.textMuted,
                                      fontSize: 12.5),
                                ),
                              ],
                            ),
                          ),
                          if (webPage != null)
                            const Icon(Icons.north_east_rounded,
                                color: AppColors.textMuted, size: 18),
                        ],
                      ),
                    ),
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

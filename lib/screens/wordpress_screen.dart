import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/api_service.dart';
import '../widgets/common_widgets.dart';

/// -----------------------------------------------------------------------
/// IMPORTANTE: Cambia [_baseUrl] por el sitio WordPress que publicaste en
/// el foro del curso (debe tener la REST API habilitada en /wp-json).
/// -----------------------------------------------------------------------
class WordpressScreen extends StatefulWidget {
  const WordpressScreen({super.key});

  @override
  State<WordpressScreen> createState() => _WordpressScreenState();
}

class _WordpressScreenState extends State<WordpressScreen> {
  // TODO: reemplaza por el sitio que publicaste en el foro de ITLA.
  static const _baseUrl = 'https://wordpress.org/news';
  static const _logoUrl =
      'https://s.w.org/style/images/about/WordPress-logotype-simplified.png';

  bool _loading = true;
  String? _error;
  List<dynamic> _posts = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final data = await ApiService.getWordpressPosts(baseUrl: _baseUrl);
      setState(() => _posts = data);
    } catch (e) {
      setState(() => _error = 'No se pudieron cargar las noticias: $e');
    } finally {
      setState(() => _loading = false);
    }
  }

  String _stripHtml(String html) {
    return html
        .replaceAll(RegExp(r'<[^>]*>'), '')
        .replaceAll('&hellip;', '…')
        .replaceAll('&nbsp;', ' ')
        .replaceAll('&#8217;', "'")
        .replaceAll('&#8220;', '"')
        .replaceAll('&#8221;', '"')
        .trim();
  }

  Future<void> _open(String url) async {
    final uri = Uri.tryParse(url);
    if (uri != null) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Noticias WordPress'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _load),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Center(
              child: Image.network(
                _logoUrl,
                height: 60,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.language, size: 60),
              ),
            ),
            const SizedBox(height: 16),
            if (_loading) const Center(child: CircularProgressIndicator()),
            if (_error != null) ErrorMessage(message: _error!),
            ..._posts.map((p) {
              final post = p as Map<String, dynamic>;
              final title = _stripHtml(post['title']?['rendered'] ?? '');
              final excerpt = _stripHtml(post['excerpt']?['rendered'] ?? '');
              final link = post['link'] as String? ?? '';

              return Card(
                margin: const EdgeInsets.only(bottom: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title,
                          style: const TextStyle(
                              fontSize: 17, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text(
                        excerpt,
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 10),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton.icon(
                          onPressed: () => _open(link),
                          icon: const Icon(Icons.open_in_new),
                          label: const Text('Visitar'),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

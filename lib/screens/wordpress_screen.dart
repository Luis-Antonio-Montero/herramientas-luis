import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

/// -----------------------------------------------------------------------
/// IMPORTANTE: Cambia [_baseUrl] por el sitio WordPress que publicaste en
/// el foro del curso (debe tener la REST API habilitada en /wp-json).
///
/// Nota: raysaelectroindustrial.com (uno de los proyectos de Luis Montero)
/// SÍ es WordPress, pero su sección de Blog aún no tiene artículos
/// publicados. En cuanto publiques posts ahí, cambia _baseUrl a:
///   'https://raysaelectroindustrial.com'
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
        title: const Text('Noticias'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh_rounded), onPressed: _load),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _load,
        color: AppColors.amber,
        backgroundColor: AppColors.surface,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 30),
          children: [
            const ToolHeader(
              code: 'N.06 · WP REST API',
              title: 'Últimas publicaciones',
              subtitle:
                  'Las 3 noticias más recientes del sitio WordPress '
                  'configurado, con enlace a la nota original.',
              accent: AppColors.teal,
            ),
            const SizedBox(height: 20),
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Image.network(
                  _logoUrl,
                  height: 42,
                  errorBuilder: (_, __, ___) =>
                      const Icon(Icons.language_rounded, size: 42),
                ),
              ),
            ),
            const SizedBox(height: 22),
            if (_loading)
              const Padding(
                padding: EdgeInsets.only(top: 20),
                child: Center(
                    child: CircularProgressIndicator(color: AppColors.amber)),
              ),
            if (_error != null) ErrorMessage(message: _error!),
            ..._posts.map((p) {
              final post = p as Map<String, dynamic>;
              final title = _stripHtml(post['title']?['rendered'] ?? '');
              final excerpt = _stripHtml(post['excerpt']?['rendered'] ?? '');
              final link = post['link'] as String? ?? '';

              return Container(
                margin: const EdgeInsets.only(bottom: 14),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.stroke),
                ),
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.rss_feed_rounded,
                            color: AppColors.teal, size: 18),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(title,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w700, height: 1.25)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Text(
                      excerpt,
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          color: AppColors.textMuted, height: 1.4),
                    ),
                    const SizedBox(height: 12),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        onPressed: () => _open(link),
                        style: TextButton.styleFrom(
                            foregroundColor: AppColors.teal),
                        icon: const Icon(Icons.north_east_rounded, size: 16),
                        label: const Text('VISITAR'),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

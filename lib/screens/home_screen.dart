import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _items = [
    _Tool('01', 'GÉNERO', 'Predicción por nombre', Icons.wc_rounded, '/gender',
        AppColors.genderPink),
    _Tool('02', 'EDAD', 'Estimación por nombre', Icons.cake_rounded, '/age',
        AppColors.teal),
    _Tool('03', 'UNIVERSIDADES', 'Buscador por país', Icons.school_rounded,
        '/universities', AppColors.amber),
    _Tool('04', 'CLIMA RD', 'Pronóstico en vivo', Icons.wb_sunny_rounded,
        '/weather', Color(0xFFFFC24B)),
    _Tool('05', 'POKÉDEX', 'Ficha + sonido', Icons.catching_pokemon_rounded,
        '/pokemon', Color(0xFFEF5350)),
    _Tool('06', 'NOTICIAS', 'Feed de WordPress', Icons.rss_feed_rounded,
        '/wordpress', AppColors.teal),
    _Tool('07', 'PERFIL', 'Acerca del autor', Icons.badge_rounded, '/about',
        AppColors.amber),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: _Hero()),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
            sliver: SliverToBoxAdapter(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Text(
                      'INVENTARIO',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            letterSpacing: 1.2,
                          ),
                    ),
                  ),
                  Text(
                    '${_items.length} HERRAMIENTAS',
                    style: AppTheme.tagFont.copyWith(
                      fontSize: 12,
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: .92,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) => _ToolCard(tool: _items[index]),
                childCount: _items.length,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Tool {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final String route;
  final Color color;
  const _Tool(this.id, this.title, this.subtitle, this.icon, this.route,
      this.color);
}

/// Hero: foto de una caja de herramientas real, enmarcada con esquinas tipo
/// "plano técnico" (blueprint corners) y una franja diagonal de advertencia
/// — el vocabulario visual de un taller — más el titular de la app.
class _Hero extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 10),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: SizedBox(
              height: 260,
              width: double.infinity,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    'https://images.unsplash.com/photo-1581147036324-c1c89c2c8b7a?auto=format&fit=crop&w=1200&q=80',
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return Container(
                        color: AppColors.surface,
                        child: const Center(
                          child: CircularProgressIndicator(
                              color: AppColors.amber),
                        ),
                      );
                    },
                    errorBuilder: (_, __, ___) => Container(
                      color: AppColors.surface,
                      child: const Icon(Icons.handyman_rounded,
                          size: 80, color: AppColors.amber),
                    ),
                  ),
                  // Degradado para legibilidad del texto.
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(.05),
                          AppColors.bg.withOpacity(.55),
                          AppColors.bg.withOpacity(.92),
                        ],
                        stops: const [0, .55, 1],
                      ),
                    ),
                  ),
                  // Esquinas tipo "plano técnico".
                  const Positioned(
                      top: 14, left: 14, child: _BlueprintCorner()),
                  Positioned(
                    top: 14,
                    right: 14,
                    child: Transform.rotate(
                      angle: 1.5708,
                      child: const _BlueprintCorner(),
                    ),
                  ),
                  // Contenido.
                  Positioned(
                    left: 20,
                    right: 20,
                    bottom: 18,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const CatalogTag(code: '★ KIT MULTIFUNCIÓN'),
                        const SizedBox(height: 10),
                        Text(
                          'TOOLBOX',
                          style: Theme.of(context)
                              .textTheme
                              .displayMedium
                              ?.copyWith(
                                fontSize: 38,
                                height: 1,
                                letterSpacing: -.5,
                              ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Una app, siete herramientas: todo lo que\n'
                          'necesitas está aquí dentro.',
                          style: TextStyle(
                            color: AppColors.textMuted,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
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

class _BlueprintCorner extends StatelessWidget {
  const _BlueprintCorner();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 26,
      height: 26,
      child: CustomPaint(
        painter: _CornerPainter(color: AppColors.amber),
      ),
    );
  }
}

class _CornerPainter extends CustomPainter {
  final Color color;
  _CornerPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2.4
      ..style = PaintingStyle.stroke;
    canvas.drawLine(const Offset(0, 0), Offset(size.width, 0), paint);
    canvas.drawLine(const Offset(0, 0), Offset(0, size.height), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Ficha de herramienta estilo etiqueta de pegboard de taller.
class _ToolCard extends StatelessWidget {
  final _Tool tool;
  const _ToolCard({required this.tool});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: () => Navigator.pushNamed(context, tool.route),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.stroke),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: tool.color.withOpacity(.14),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      'N.${tool.id}',
                      style: AppTheme.tagFont
                          .copyWith(fontSize: 11, color: tool.color),
                    ),
                  ),
                  Icon(Icons.arrow_outward_rounded,
                      size: 16, color: AppColors.textMuted),
                ],
              ),
              const Spacer(),
              Container(
                width: 52,
                height: 52,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: tool.color.withOpacity(.12),
                  shape: BoxShape.circle,
                  border: Border.all(color: tool.color.withOpacity(.4)),
                ),
                child: Icon(tool.icon, color: tool.color, size: 26),
              ),
              const SizedBox(height: 12),
              Text(
                tool.title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontSize: 15,
                      letterSpacing: .3,
                    ),
              ),
              const SizedBox(height: 3),
              Text(
                tool.subtitle,
                style: const TextStyle(
                    color: AppColors.textMuted, fontSize: 12.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

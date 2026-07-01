import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

/// -----------------------------------------------------------------------
/// IMPORTANTE: Reemplaza los datos de ejemplo (nombre, foto, correo,
/// teléfono, redes) con tu información real.
/// -----------------------------------------------------------------------
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  Future<void> _open(String url) async {
    final uri = Uri.tryParse(url);
    if (uri != null) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Perfil')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 30),
        children: [
          const ToolHeader(
            code: 'N.07 · FICHA DE AUTOR',
            title: 'Acerca de mí',
            subtitle: 'Quién construyó este kit y cómo contactarme.',
          ),
          const SizedBox(height: 26),
          SpecCard(
            padding: const EdgeInsets.all(28),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.amber, width: 2),
                  ),
                  child: CircleAvatar(
                    radius: 62,
                    backgroundColor: AppColors.surfaceAlt,
                    // Reemplaza esta ruta por assets/icon/icon.png (tu foto real)
                    backgroundImage: const AssetImage('assets/icon/icon.png'),
                    onBackgroundImageError: (_, __) {},
                    child: const Icon(Icons.person_rounded,
                        size: 60, color: AppColors.textMuted),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  'Tu Nombre Completo',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 6),
                const CatalogTag(code: 'DESARROLLO DE SOFTWARE · ITLA'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SpecCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Icon(Icons.info_outline_rounded,
                        color: AppColors.amber, size: 18),
                    SizedBox(width: 8),
                    Text('SOBRE MÍ',
                        style: TextStyle(
                            fontWeight: FontWeight.w700, letterSpacing: .5)),
                  ],
                ),
                const SizedBox(height: 10),
                const Text(
                  'Desarrollador(a) apasionado por crear aplicaciones '
                  'móviles y web. Disponible para oportunidades laborales '
                  'y proyectos freelance.',
                  style: TextStyle(color: AppColors.textMuted, height: 1.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SpecCard(
            padding: EdgeInsets.zero,
            child: Column(
              children: [
                _ContactTile(
                  icon: Icons.email_rounded,
                  label: 'tucorreo@email.com',
                  onTap: () => _open('mailto:tucorreo@email.com'),
                ),
                const Divider(height: 1, indent: 60),
                _ContactTile(
                  icon: Icons.phone_rounded,
                  label: '+1 (809) 000-0000',
                  onTap: () => _open('tel:+18090000000'),
                ),
                const Divider(height: 1, indent: 60),
                _ContactTile(
                  icon: Icons.link_rounded,
                  label: 'linkedin.com/in/tu-usuario',
                  onTap: () => _open('https://linkedin.com/in/tu-usuario'),
                ),
                const Divider(height: 1, indent: 60),
                _ContactTile(
                  icon: Icons.code_rounded,
                  label: 'github.com/tu-usuario',
                  onTap: () => _open('https://github.com/tu-usuario'),
                  isLast: true,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ContactTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isLast;

  const _ContactTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.vertical(
          top: !isLast ? Radius.zero : Radius.zero,
          bottom: isLast ? const Radius.circular(18) : Radius.zero,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.amber.withOpacity(.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: AppColors.amber, size: 18),
              ),
              const SizedBox(width: 14),
              Expanded(child: Text(label)),
              const Icon(Icons.chevron_right_rounded,
                  color: AppColors.textMuted),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const _skills = [
    'WordPress + Elementor',
    'HTML / CSS',
    'SQL Server',
    'GitHub',
    'Jira',
  ];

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
                  child: const CircleAvatar(
                    radius: 62,
                    backgroundColor: AppColors.surfaceAlt,
                    backgroundImage: AssetImage('assets/icon/icon.png'),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  'Luis A. Montero Alcántara',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 6),
                const CatalogTag(
                    code: 'DESARROLLADOR WEB · ITLA · PROM. 2026'),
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
                  'Estudiante de Tecnólogo en Desarrollo de Software en el '
                  'ITLA (graduación 2026) y Web Specialist en Grupo Las '
                  'Cañas, donde gestiono el desarrollo y mantenimiento de '
                  'sitios web con WordPress. He entregado proyectos reales '
                  'como Raysa Electro Industrial y Helados De Ya, y cuento '
                  'con certificaciones en WordPress, Elementor y Jira. '
                  'Disponible para proyectos freelance y oportunidades '
                  'laborales en desarrollo web.',
                  style: TextStyle(color: AppColors.textMuted, height: 1.5),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children:
                      _skills.map((s) => Chip(label: Text(s))).toList(),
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
                  label: 'negociosla52@gmail.com',
                  onTap: () => _open('mailto:negociosla52@gmail.com'),
                ),
                const Divider(height: 1, indent: 60),
                _ContactTile(
                  icon: Icons.chat_rounded,
                  label: 'WhatsApp: +1 809-463-6109',
                  onTap: () => _open('https://wa.me/18094636109'),
                ),
                const Divider(height: 1, indent: 60),
                _ContactTile(
                  icon: Icons.link_rounded,
                  label: 'linkedin.com/in/luis-amontero-alcantara',
                  onTap: () => _open(
                      'https://www.linkedin.com/in/luis-amontero-alcantara-6b7b0b371'),
                ),
                const Divider(height: 1, indent: 60),
                _ContactTile(
                  icon: Icons.language_rounded,
                  label: 'negociosla52.com',
                  onTap: () => _open('https://negociosla52.com/'),
                  isLast: true,
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          const Center(
            child: Text(
              'Santo Domingo, D.N. · República Dominicana',
              style: TextStyle(color: AppColors.textMuted, fontSize: 12.5),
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

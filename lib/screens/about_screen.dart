import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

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
      appBar: AppBar(title: const Text('Acerca de mí')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          CircleAvatar(
            radius: 70,
            backgroundColor: Colors.deepPurple.shade100,
            // Reemplaza esta ruta por assets/icon/icon.png (tu foto real)
            backgroundImage: const AssetImage('assets/icon/icon.png'),
            onBackgroundImageError: (_, __) {},
            child: const Icon(Icons.person, size: 70, color: Colors.white70),
          ),
          const SizedBox(height: 20),
          const Center(
            child: Text(
              'Tu Nombre Completo',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          const Center(
            child: Text(
              'Estudiante de Desarrollo de Software - ITLA',
              style: TextStyle(fontSize: 15, color: Colors.grey),
            ),
          ),
          const SizedBox(height: 24),
          Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Sobre mí',
                      style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 8),
                  const Text(
                    'Desarrollador(a) apasionado por crear aplicaciones '
                    'móviles y web. Disponible para oportunidades laborales '
                    'y proyectos freelance.',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.email, color: Colors.deepPurple),
                  title: const Text('tucorreo@email.com'),
                  onTap: () => _open('mailto:tucorreo@email.com'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.phone, color: Colors.deepPurple),
                  title: const Text('+1 (809) 000-0000'),
                  onTap: () => _open('tel:+18090000000'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.link, color: Colors.deepPurple),
                  title: const Text('linkedin.com/in/tu-usuario'),
                  onTap: () => _open('https://linkedin.com/in/tu-usuario'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.code, color: Colors.deepPurple),
                  title: const Text('github.com/tu-usuario'),
                  onTap: () => _open('https://github.com/tu-usuario'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

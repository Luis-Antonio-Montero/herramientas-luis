import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _items = [
    _MenuItem('Predecir género', Icons.wc, '/gender', Colors.pinkAccent),
    _MenuItem('Predecir edad', Icons.cake, '/age', Colors.teal),
    _MenuItem('Universidades', Icons.school, '/universities', Colors.indigo),
    _MenuItem('Clima en RD', Icons.wb_sunny, '/weather', Colors.orange),
    _MenuItem('Buscar Pokémon', Icons.catching_pokemon, '/pokemon',
        Colors.redAccent),
    _MenuItem(
        'Noticias WordPress', Icons.article, '/wordpress', Colors.blueGrey),
    _MenuItem('Acerca de mí', Icons.person, '/about', Colors.deepPurple),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ITLA Multi App')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Vista 1: foto de una caja de herramientas.
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              'https://images.unsplash.com/photo-1581147036324-c1c89c2c8b7a?auto=format&fit=crop&w=900&q=80',
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
              loadingBuilder: (context, child, progress) {
                if (progress == null) return child;
                return const SizedBox(
                  height: 200,
                  child: Center(child: CircularProgressIndicator()),
                );
              },
              errorBuilder: (context, error, stackTrace) => Container(
                height: 200,
                color: Colors.grey.shade300,
                child: const Icon(Icons.handyman, size: 80),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            'Esta app es tu "caja de herramientas": varias utilidades '
            'en una sola aplicación.',
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.1,
            ),
            itemBuilder: (context, index) {
              final item = _items[index];
              return _MenuCard(item: item);
            },
          ),
        ],
      ),
    );
  }
}

class _MenuItem {
  final String title;
  final IconData icon;
  final String route;
  final Color color;
  const _MenuItem(this.title, this.icon, this.route, this.color);
}

class _MenuCard extends StatelessWidget {
  final _MenuItem item;
  const _MenuCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => Navigator.pushNamed(context, item.route),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(item.icon, size: 40, color: item.color),
              const SizedBox(height: 10),
              Text(
                item.title,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

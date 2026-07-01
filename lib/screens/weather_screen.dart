import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../widgets/common_widgets.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  bool _loading = true;
  String? _error;
  Map<String, dynamic>? _data;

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
      final data = await ApiService.getWeatherRD();
      setState(() => _data = data);
    } catch (e) {
      setState(() => _error = 'No se pudo obtener el clima: $e');
    } finally {
      setState(() => _loading = false);
    }
  }

  // Códigos WMO -> descripción e ícono simplificados.
  ({String desc, IconData icon}) _describe(int code) {
    if (code == 0) return (desc: 'Cielo despejado', icon: Icons.wb_sunny);
    if (code <= 2) return (desc: 'Parcialmente nublado', icon: Icons.wb_cloudy);
    if (code == 3) return (desc: 'Nublado', icon: Icons.cloud);
    if (code == 45 || code == 48) return (desc: 'Neblina', icon: Icons.foggy);
    if (code >= 51 && code <= 57) {
      return (desc: 'Llovizna', icon: Icons.grain);
    }
    if (code >= 61 && code <= 67) {
      return (desc: 'Lluvia', icon: Icons.umbrella);
    }
    if (code >= 80 && code <= 82) {
      return (desc: 'Chubascos', icon: Icons.beach_access);
    }
    if (code >= 95) {
      return (desc: 'Tormenta eléctrica', icon: Icons.thunderstorm);
    }
    return (desc: 'Condición variable', icon: Icons.cloud);
  }

  @override
  Widget build(BuildContext context) {
    final current = _data?['current'] as Map<String, dynamic>?;
    final daily = _data?['daily'] as Map<String, dynamic>?;
    final weatherCode = current?['weather_code'] as int?;
    final info = weatherCode != null ? _describe(weatherCode) : null;
    final today = DateTime.now();
    final dateStr =
        '${today.day.toString().padLeft(2, '0')}/${today.month.toString().padLeft(2, '0')}/${today.year}';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Clima en RD'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _load),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            if (_loading) const Center(child: CircularProgressIndicator()),
            if (_error != null) ErrorMessage(message: _error!),
            if (!_loading && current != null && info != null)
              Card(
                elevation: 4,
                color: Colors.lightBlue.shade50,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      const Text('Santo Domingo, República Dominicana',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w600)),
                      Text(dateStr,
                          style: TextStyle(color: Colors.grey.shade700)),
                      const SizedBox(height: 16),
                      Icon(info.icon, size: 90, color: Colors.orange.shade700),
                      const SizedBox(height: 8),
                      Text(info.desc,
                          style: const TextStyle(
                              fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 10),
                      Text(
                        '${current['temperature_2m']}°C',
                        style: const TextStyle(
                            fontSize: 42, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _InfoChip(
                              icon: Icons.water_drop,
                              label:
                                  'Humedad: ${current['relative_humidity_2m']}%'),
                          _InfoChip(
                              icon: Icons.air,
                              label:
                                  'Viento: ${current['wind_speed_10m']} km/h'),
                        ],
                      ),
                      if (daily != null) ...[
                        const Divider(height: 32),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _InfoChip(
                              icon: Icons.arrow_upward,
                              label:
                                  'Máx: ${(daily['temperature_2m_max'] as List).first}°C',
                            ),
                            _InfoChip(
                              icon: Icons.arrow_downward,
                              label:
                                  'Mín: ${(daily['temperature_2m_min'] as List).first}°C',
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 18),
      label: Text(label),
      backgroundColor: Colors.white,
    );
  }
}

import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../theme/app_theme.dart';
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

  ({String desc, IconData icon}) _describe(int code) {
    if (code == 0) return (desc: 'Cielo despejado', icon: Icons.wb_sunny_rounded);
    if (code <= 2) {
      return (desc: 'Parcialmente nublado', icon: Icons.wb_cloudy_rounded);
    }
    if (code == 3) return (desc: 'Nublado', icon: Icons.cloud_rounded);
    if (code == 45 || code == 48) {
      return (desc: 'Neblina', icon: Icons.foggy);
    }
    if (code >= 51 && code <= 57) {
      return (desc: 'Llovizna', icon: Icons.grain_rounded);
    }
    if (code >= 61 && code <= 67) {
      return (desc: 'Lluvia', icon: Icons.umbrella_rounded);
    }
    if (code >= 80 && code <= 82) {
      return (desc: 'Chubascos', icon: Icons.beach_access_rounded);
    }
    if (code >= 95) {
      return (desc: 'Tormenta eléctrica', icon: Icons.thunderstorm_rounded);
    }
    return (desc: 'Condición variable', icon: Icons.cloud_rounded);
  }

  @override
  Widget build(BuildContext context) {
    final current = _data?['current'] as Map<String, dynamic>?;
    final daily = _data?['daily'] as Map<String, dynamic>?;
    final weatherCode = current?['weather_code'] as int?;
    final info = weatherCode != null ? _describe(weatherCode) : null;
    final today = DateTime.now();
    const meses = [
      'ene', 'feb', 'mar', 'abr', 'may', 'jun',
      'jul', 'ago', 'sep', 'oct', 'nov', 'dic'
    ];
    final dateStr = '${today.day} de ${meses[today.month - 1]}, ${today.year}';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Clima RD'),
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
              code: 'N.04 · OPEN-METEO',
              title: 'Clima en tiempo real',
              subtitle:
                  'Condiciones actuales para Santo Domingo, República '
                  'Dominicana, actualizadas al instante.',
              accent: Color(0xFFFFC24B),
            ),
            const SizedBox(height: 22),
            if (_loading)
              const Padding(
                padding: EdgeInsets.only(top: 40),
                child: Center(
                    child: CircularProgressIndicator(color: AppColors.amber)),
              ),
            if (_error != null) ErrorMessage(message: _error!),
            if (!_loading && current != null && info != null)
              SpecCard(
                padding: const EdgeInsets.all(26),
                child: Column(
                  children: [
                    const Text('SANTO DOMINGO, RD',
                        style: TextStyle(
                            letterSpacing: 1.2,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textPrimary)),
                    const SizedBox(height: 4),
                    Text(dateStr,
                        style: const TextStyle(color: AppColors.textMuted)),
                    const SizedBox(height: 18),
                    Icon(info.icon, size: 84, color: const Color(0xFFFFC24B)),
                    const SizedBox(height: 10),
                    Text(info.desc,
                        style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 6),
                    Text(
                      '${current['temperature_2m']}°C',
                      style: Theme.of(context)
                          .textTheme
                          .displayMedium
                          ?.copyWith(fontSize: 52),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _StatChip(
                          icon: Icons.water_drop_rounded,
                          label: 'Humedad',
                          value: '${current['relative_humidity_2m']}%',
                        ),
                        _StatChip(
                          icon: Icons.air_rounded,
                          label: 'Viento',
                          value: '${current['wind_speed_10m']} km/h',
                        ),
                      ],
                    ),
                    if (daily != null) ...[
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 18),
                        child: Divider(height: 1),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _StatChip(
                            icon: Icons.arrow_upward_rounded,
                            label: 'Máxima',
                            value:
                                '${(daily['temperature_2m_max'] as List).first}°C',
                            color: AppColors.danger,
                          ),
                          _StatChip(
                            icon: Icons.arrow_downward_rounded,
                            label: 'Mínima',
                            value:
                                '${(daily['temperature_2m_min'] as List).first}°C',
                            color: AppColors.teal,
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatChip({
    required this.icon,
    required this.label,
    required this.value,
    this.color = AppColors.amber,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(height: 6),
        Text(value,
            style: const TextStyle(
                fontWeight: FontWeight.w700, fontSize: 15)),
        Text(label,
            style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
      ],
    );
  }
}

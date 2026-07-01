import 'dart:convert';
import 'package:http/http.dart' as http;

/// Centraliza todas las llamadas a APIs externas usadas en la app.
class ApiService {
  static const _timeout = Duration(seconds: 15);

  /// https://api.genderize.io/?name=irma
  static Future<Map<String, dynamic>> getGender(String name) async {
    final uri = Uri.parse(
        'https://api.genderize.io/?name=${Uri.encodeQueryComponent(name)}');
    final res = await http.get(uri).timeout(_timeout);
    if (res.statusCode != 200) {
      throw Exception('Error consultando genderize (${res.statusCode})');
    }
    return json.decode(res.body) as Map<String, dynamic>;
  }

  /// https://api.agify.io/?name=meelad
  static Future<Map<String, dynamic>> getAge(String name) async {
    final uri = Uri.parse(
        'https://api.agify.io/?name=${Uri.encodeQueryComponent(name)}');
    final res = await http.get(uri).timeout(_timeout);
    if (res.statusCode != 200) {
      throw Exception('Error consultando agify (${res.statusCode})');
    }
    return json.decode(res.body) as Map<String, dynamic>;
  }

  /// https://adamix.net/proxy.php?country=Dominican+Republic
  static Future<List<dynamic>> getUniversities(String country) async {
    final uri = Uri.parse(
        'https://adamix.net/proxy.php?country=${Uri.encodeQueryComponent(country)}');
    final res = await http.get(uri).timeout(_timeout);
    if (res.statusCode != 200) {
      throw Exception('Error consultando universidades (${res.statusCode})');
    }
    return json.decode(res.body) as List<dynamic>;
  }

  /// Open-Meteo, sin API key. Coordenadas de Santo Domingo, RD.
  static Future<Map<String, dynamic>> getWeatherRD() async {
    const lat = 18.4861;
    const lon = -69.9312;
    final uri = Uri.parse(
        'https://api.open-meteo.com/v1/forecast?latitude=$lat&longitude=$lon'
        '&current=temperature_2m,relative_humidity_2m,weather_code,wind_speed_10m,is_day'
        '&daily=temperature_2m_max,temperature_2m_min,weather_code'
        '&timezone=America%2FSanto_Domingo');
    final res = await http.get(uri).timeout(_timeout);
    if (res.statusCode != 200) {
      throw Exception('Error consultando el clima (${res.statusCode})');
    }
    return json.decode(res.body) as Map<String, dynamic>;
  }

  /// https://pokeapi.co/api/v2/pokemon/pikachu
  static Future<Map<String, dynamic>> getPokemon(String name) async {
    final uri = Uri.parse(
        'https://pokeapi.co/api/v2/pokemon/${Uri.encodeComponent(name.trim().toLowerCase())}');
    final res = await http.get(uri).timeout(_timeout);
    if (res.statusCode != 200) {
      throw Exception('Pokemon no encontrado (${res.statusCode})');
    }
    return json.decode(res.body) as Map<String, dynamic>;
  }

  /// API REST de WordPress (wp-json). Cambia [baseUrl] por el sitio que
  /// publicaste en el foro del curso.
  /// Ejemplo funcional: https://wordpress.org/news/wp-json
  static Future<List<dynamic>> getWordpressPosts({
    String baseUrl = 'https://wordpress.org/news',
    int perPage = 3,
  }) async {
    final uri = Uri.parse(
        '$baseUrl/wp-json/wp/v2/posts?per_page=$perPage&_embed=true');
    final res = await http.get(uri).timeout(_timeout);
    if (res.statusCode != 200) {
      throw Exception('Error consultando WordPress (${res.statusCode})');
    }
    return json.decode(res.body) as List<dynamic>;
  }
}

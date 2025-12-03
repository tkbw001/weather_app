import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';
import '../consts.dart';

class WeatherService {
 
  static const String apiKey = openWeatherApiKey;
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  // 1. بحث بالاسم (مع دعم اللغة)
  Future<Weather> getWeather(String cityName, {String lang = 'en'}) async {
    final Uri url = Uri.parse('$baseUrl?q=$cityName&appid=$apiKey&units=metric&lang=$lang');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return Weather.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load weather');
    }
  }

  // 2. 🆕 بحث بالـ GPS (خط الطول والعرض)
  Future<Weather> getWeatherByLocation(double lat, double lon, {String lang = 'en'}) async {
    final Uri url = Uri.parse('$baseUrl?lat=$lat&lon=$lon&appid=$apiKey&units=metric&lang=$lang');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      return Weather.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to load weather from location');
    }
  }
}
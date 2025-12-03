import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:geolocator/geolocator.dart'; // تأكد إنك ضفت المكتبة دي في pubspec
import '../models/weather_model.dart';
import '../services/weather_service.dart';

class WeatherProvider with ChangeNotifier {
  final WeatherService _weatherService = WeatherService();

  Weather? _weather;
  bool _isLoading = false;
  String _error = '';
  List<String> _favorites = [];
  bool _isCelsius = true;
  String _language = 'en';

  Weather? get weather => _weather;
  bool get isLoading => _isLoading;
  String get error => _error;
  List<String> get favorites => _favorites;
  bool get isCelsius => _isCelsius;
  String get language => _language;

  WeatherProvider() {
    loadFavorites();
  }

  // --- دوال الترجمة ---
  Map<String, String> get texts {
    if (_language == 'ar') {
      return {
        'humidity': 'الرطوبة',
        'wind': 'الرياح',
        'feels_like': 'الإحساس',
        'settings': 'الإعدادات',
        'language': 'اللغة',
        'temp_unit': 'وحدة الحرارة',
        'search_hint': 'اكتب اسم المدينة...',
        'error': 'المدينة غير موجودة',
        'favorites': 'المفضلة',
        'gps_error': 'خدمة الموقع غير مفعلة',
      };
    } else {
      return {
        'humidity': 'Humidity',
        'wind': 'Wind',
        'feels_like': 'Feels Like',
        'settings': 'Settings',
        'language': 'Language',
        'temp_unit': 'Temperature Unit',
        'search_hint': 'Enter city name...',
        'error': 'City not found',
        'favorites': 'Favorites',
        'gps_error': 'Location services are disabled',
      };
    }
  }

  void toggleLanguage(String lang) {
    _language = lang;
    notifyListeners();
    if (_weather != null) {
      fetchWeather(_weather!.cityName);
    }
  }

  void toggleUnit(bool value) {
    _isCelsius = value;
    notifyListeners();
  }

  // --- دوال التحويل (كانت ضايعة بره الكلاس) ---
  String getTemperatureFormatted() {
    if (_weather == null) return "--";
    if (_isCelsius) {
      return '${_weather!.temperature.round()}°C';
    } else {
      final fahrenheit = (_weather!.temperature * 9 / 5) + 32;
      return '${fahrenheit.round()}°F';
    }
  }

  String getFeelsLikeFormatted() {
    if (_weather == null) return "--";
    if (_isCelsius) {
      return '${_weather!.feelsLike.round()}°';
    } else {
      final fahrenheit = (_weather!.feelsLike * 9 / 5) + 32;
      return '${fahrenheit.round()}°';
    }
  }

  // --- دوال البحث ---
  Future<void> fetchWeather(String cityName) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _weather = await _weatherService.getWeather(cityName, lang: _language);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = texts['error']!;
      _isLoading = false;
      _weather = null;
      notifyListeners();
    }
  }

  Future<void> fetchWeatherByLocation() async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw Exception(texts['gps_error']);
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          throw Exception('Location permissions are denied');
        }
      }

      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      _weather = await _weatherService.getWeatherByLocation(
        position.latitude, 
        position.longitude, 
        lang: _language
      );
      
      _isLoading = false;
      notifyListeners();

    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // --- دوال المفضلات ---
  bool isFavorite(String cityName) => _favorites.contains(cityName);

  Future<void> toggleFavorite(String cityName) async {
    final prefs = await SharedPreferences.getInstance();
    if (_favorites.contains(cityName)) {
      _favorites.remove(cityName);
    } else {
      _favorites.add(cityName);
    }
    await prefs.setStringList('favorite_cities', _favorites);
    notifyListeners();
  }

  Future<void> loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    _favorites = prefs.getStringList('favorite_cities') ?? [];
    notifyListeners();
  }
}
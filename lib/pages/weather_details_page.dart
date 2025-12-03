import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';

class WeatherDetailsPage extends StatelessWidget {
  const WeatherDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context);
    final weather = provider.weather;

    if (weather == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(weather.cityName),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(
              provider.isFavorite(weather.cityName)
                  ? Icons.favorite
                  : Icons.favorite_border,
              color: Colors.red,
            ),
            onPressed: () {
              provider.toggleFavorite(weather.cityName);
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 1. الصورة (الشمس)
              Image.network(
                'https://openweathermap.org/img/wn/${weather.iconCode}@4x.png',
                width: 150,
                height: 150,
                errorBuilder: (context, error, stackTrace) {
                  return const Icon(Icons.cloud, size: 100, color: Colors.grey);
                },
              ),

              // 2. الوقت
              Text(
                _formatLocalTime(weather.timezone),
                style: const TextStyle(fontSize: 18, color: Colors.grey),
              ),

              const SizedBox(height: 10),

              // 3. درجة الحرارة الكبيرة (بتتغير حسب الإعدادات)
              Text(
                provider.getTemperatureFormatted(),
                style: const TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
              ),

              // 4. الوصف
              Text(
                weather.description.toUpperCase(),
                style: const TextStyle(fontSize: 24, letterSpacing: 1.5),
              ),

              const SizedBox(height: 30),
              const Divider(),
              const SizedBox(height: 30),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildInfoCard(
                    icon: Icons.water_drop,
                    label: provider.texts['humidity']!, // ترجمة
                    value: "${weather.humidity}%",
                  ),
                  _buildInfoCard(
                    icon: Icons.air,
                    label: provider.texts['wind']!, // ترجمة
                    value: "${weather.windSpeed} m/s",
                  ),
                  _buildInfoCard(
                    icon: Icons.thermostat,
                    label: provider.texts['feels_like']!, // ترجمة
                    value: provider.getFeelsLikeFormatted(),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // الويدجت الصغيرة (رجعت سليمة زي الأول)
  Widget _buildInfoCard({required IconData icon, required String label, required String value}) {
    return Column(
      children: [
        Icon(icon, size: 30, color: Colors.blue),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(color: Colors.grey)),
        const SizedBox(height: 4),
        Text(
          value, // بتعرض القيمة اللي مبعوتالها بس
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
  

  String _formatLocalTime(int timezoneOffset) {
    DateTime nowUtc = DateTime.now().toUtc();
    DateTime localTime = nowUtc.add(Duration(seconds: timezoneOffset));
    String hour = localTime.hour.toString().padLeft(2, '0');
    String minute = localTime.minute.toString().padLeft(2, '0');
    return "Local Time: $hour:$minute";
  }
}
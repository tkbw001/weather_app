import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import 'weather_details_page.dart';
import 'favorites_page.dart';
import 'settings_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final weatherProvider = Provider.of<WeatherProvider>(context);
    final texts = weatherProvider.texts; // الترجمة

    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather App ☁️'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.list),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const FavoritesPage())),
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const SettingsPage())),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // شريط البحث + زرار GPS
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: InputDecoration(
                      hintText: texts['search_hint'], // ترجمة
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.search),
                        onPressed: () {
                          if (_controller.text.isNotEmpty) {
                            weatherProvider.fetchWeather(_controller.text);
                          }
                        },
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                // 🆕 زرار الـ GPS
                Container(
                  decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.my_location, color: Colors.white),
                    onPressed: () {
                      weatherProvider.fetchWeatherByLocation();
                    },
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 20),

            if (weatherProvider.isLoading)
              const CircularProgressIndicator()
            else if (weatherProvider.error.isNotEmpty)
              Text(weatherProvider.error, style: const TextStyle(color: Colors.red, fontSize: 16))
            else if (weatherProvider.weather != null)
              GestureDetector(
                onTap: () {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => const WeatherDetailsPage()));
                },
                child: Card(
                  color: Colors.blue[100],
                  elevation: 5,
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(weatherProvider.weather!.cityName, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                            Text(weatherProvider.weather!.description),
                          ],
                        ),
                        Text(weatherProvider.getTemperatureFormatted(), style: const TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                ),
              )
            else
              Text(texts['search_hint']!),
          ],
        ),
      ),
    );
  }
}
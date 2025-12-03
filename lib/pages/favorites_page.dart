import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import 'weather_details_page.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    // هات قايمة المدن المتسجلة من المدير
    final favorites = Provider.of<WeatherProvider>(context).favorites;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Favorites ❤️'),
        centerTitle: true,
      ),
      body: favorites.isEmpty
          ? const Center(child: Text("No favorites yet")) // لو القايمة فاضية
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final cityName = favorites[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  child: ListTile(
                    title: Text(cityName, style: const TextStyle(fontSize: 18)),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      // لما يدوس على اسم المدينة، المدير يروح يجيب طقسها
                      Provider.of<WeatherProvider>(context, listen: false)
                          .fetchWeather(cityName);
                      
                      // وبعدين نفتح صفحة التفاصيل
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const WeatherDetailsPage(),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
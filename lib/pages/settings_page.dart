import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context);
    // بنجيب النصوص المترجمة
    final texts = provider.texts;

    return Scaffold(
      appBar: AppBar(
        title: Text('${texts['settings']} ⚙️'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // 1. كارت الحرارة
            Card(
              child: ListTile(
                title: Text(texts['temp_unit']!),
                subtitle: Text(provider.isCelsius ? "Celsius (°C)" : "Fahrenheit (°F)"),
                trailing: Switch(
                  value: provider.isCelsius,
                  activeColor: Colors.blue,
                  onChanged: (value) => provider.toggleUnit(value),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // 🆕 2. كارت اللغة
            Card(
              child: ListTile(
                title: Text(texts['language']!),
                subtitle: Text(provider.language == 'en' ? "English" : "العربية"),
                trailing: DropdownButton<String>(
                  value: provider.language,
                  underline: Container(), // عشان نشيل الخط اللي تحت
                  onChanged: (String? newValue) {
                    if (newValue != null) {
                      provider.toggleLanguage(newValue);
                    }
                  },
                  items: const [
                    DropdownMenuItem(value: 'en', child: Text("English")),
                    DropdownMenuItem(value: 'ar', child: Text("العربية")),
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
# 🌤️ Flutter Weather App

A comprehensive multi-page mobile application developed with Flutter that provides real-time weather data using the OpenWeatherMap API.

## ✨ Features
* [cite_start]**Real-time Weather:** Fetch current weather data by city name[cite: 17, 21].
* [cite_start]**GPS Location:** Get weather for your current location automatically[cite: 40].
* [cite_start]**Detailed Insights:** View temperature, humidity, wind speed, "feels like" temperature, and local time [cite: 21-30].
* [cite_start]**Favorites System:** Save your favorite cities locally using `shared_preferences` for quick access[cite: 32, 57].
* **Customizable Settings:**
    * [cite_start]Toggle between **Celsius (°C)** and **Fahrenheit (°F)**[cite: 36].
    * Switch language between **English** and **Arabic** (Localization).
* [cite_start]**Clean UI:** Responsive design with dynamic weather icons[cite: 61, 62].

## 🛠️ Tech Stack & Architecture
* **Framework:** Flutter (Dart)
* [cite_start]**State Management:** Provider [cite: 51]
* [cite_start]**Networking:** HTTP package for REST API integration [cite: 4]
* [cite_start]**Local Storage:** Shared Preferences [cite: 57]
* **Location:** Geolocator package
* [cite_start]**Architecture:** Separation of concerns (Models, Providers, Services, Pages)[cite: 65].

## 🚀 Setup & Installation

1.  **Clone the repository:**
    ```bash
    git clone <your-repo-link>
    cd weather_app
    ```

2.  **Install dependencies:**
    ```bash
    flutter pub get
    ```

3.  **🔑 API Key Configuration (Crucial Step):**
    The API key is **not** included in the source code for security reasons[cite: 73]. You must add it manually:
    * Navigate to the `lib/` directory.
    * Create a file named `consts.dart`.
    * Add your OpenWeatherMap API key as follows:
        ```dart
        const String openWeatherApiKey = 'YOUR_API_KEY_HERE';
        ```

4.  **Run the app:**
    ```bash
    flutter run
    ```

## 📸 Screenshots

| Home & Search | Weather Details |
|:---:|:---:|
| ![Home Screen](screenshots/home.png) | ![Details Screen](screenshots/details.png) |

| Settings (Language & Unit) | Favorites List |
|:---:|:---:|
| ![Settings Screen](screenshots/settings.png) | ![Favorites Screen](screenshots/favorites.png) |

---
**Student Name:** (AbdElrahman Hossam )
**ID:** (2305573)
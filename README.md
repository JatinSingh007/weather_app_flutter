# Weather App

A sleek, dark-themed weather application built with Flutter. Displays current weather conditions, hourly forecasts, and environmental metrics for cities in the UK.

## Features

- **Current Weather** — Temperature, weather condition, and dynamic icons (sun/clouds)
- **Hourly Forecast** — Scrollable horizontal list of upcoming hourly weather
- **Additional Information** — Humidity, wind speed, and atmospheric pressure
- **Refresh** — Pull latest data with the refresh button in the app bar
- **Dark Theme** — Modern dark UI with frosted glass-style cards

## Screenshots

<img src="screenshots/app-screenshot.png" width="300" alt="Weather App on Pixel 5" />

## Tech Stack

- **Flutter** — Cross-platform UI framework
- **OpenWeatherMap API** — 5-day forecast data
- **HTTP** — API requests
- **Intl** — Date/time formatting

## Getting Started

### Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install) (3.3.4 or higher)
- An [OpenWeatherMap API key](https://openweathermap.org/api)

### Setup

1. **Clone the repository**
   ```bash
   git clone https://github.com/your-username/weather-app.git
   cd weather-app/weather_app
   ```

2. **Add your API key**  
   Create a `lib/secrets.dart` file with your OpenWeatherMap API key:
   ```dart
   const openWeatherMapApiKey = "your_api_key_here";
   ```

3. **Install dependencies**
   ```bash
   flutter pub get
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## Project Structure

```
lib/
├── main.dart              # App entry point
├── weather_screen.dart    # Main screen with weather UI and API logic
├── hourly_weather_card.dart  # Hourly forecast card widget
├── info_column.dart       # Reusable info column (humidity, wind, pressure)
└── secrets.dart           # API key (add this, do not commit)
```

## API

Uses the [OpenWeatherMap 5 Day Forecast API](https://openweathermap.org/forecast5):

```
https://api.openweathermap.org/data/2.5/forecast?q={city},uk&APPID={key}&units=metric
```

## License

MIT

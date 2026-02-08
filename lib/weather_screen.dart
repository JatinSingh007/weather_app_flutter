import 'dart:convert';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app/info_column.dart';
import 'package:weather_app/secrets.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

Future<Map<String, dynamic>> getWeatherData(String cityName) async {
  try {
    final response = await http.get(Uri.parse(
        'https://api.openweathermap.org/data/2.5/weather?q=$cityName&appid=$openWeatherMapApiKey&units=metric'));
    if (response.statusCode != 200) {
      throw Exception('Failed to load weather: ${response.statusCode}');
    }
    final data = jsonDecode(response.body) as Map<String, dynamic>;
    return data;
  } catch (e) {
    rethrow;
  }
}

class _WeatherScreenState extends State<WeatherScreen> {
  @override
  void initState() {
    super.initState();
    getWeatherData('London');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Weather App',
          style: TextStyle(
              color: Colors.white, fontSize: 25, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              setState(() {});
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: FutureBuilder(
        future: getWeatherData('London'),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (snapshot.hasData) {
            final weatherData = snapshot.data!;
            final temp = (weatherData['main']?['temp'] ?? 0.0) as num;
            final weather =
                (weatherData['weather'] as List?)?.isNotEmpty == true
                    ? (weatherData['weather'][0]['main'] ?? 'Sunny') as String
                    : 'Sunny';
            final humidity = (weatherData['main']?['humidity'] ?? 0) as num;
            final windSpeed = (weatherData['wind']?['speed'] ?? 0.0) as num;
            final pressure = (weatherData['main']?['pressure'] ?? 0) as num;

            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: Card(
                        elevation: 6,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(15),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(15),
                            child: BackdropFilter(
                              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                              child: Padding(
                                padding: const EdgeInsets.all(16.0),
                                child: Column(
                                  children: [
                                    Text(
                                      '${temp.toStringAsFixed(1)}°C',
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 32,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    const SizedBox(
                                      height: 20,
                                    ),
                                    weather == "Clouds" || weather == "Rain"
                                        ? const Icon(
                                            Icons.cloud,
                                            color: Colors.white,
                                            size: 100,
                                          )
                                        : const Icon(
                                            Icons.wb_sunny,
                                            color: Colors.white,
                                            size: 100,
                                          ),
                                    const SizedBox(
                                      height: 20,
                                    ),
                                    Text(
                                      weather,
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 24,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        )),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  const Text(
                    'Hourly Forecast',
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  SizedBox(
                    height: 150,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: 24,
                      itemBuilder: (context, index) {
                        return const Card(
                          elevation: 6,
                          child: Padding(
                            padding: EdgeInsets.all(18.0),
                            child: Column(
                              children: [
                                Text(
                                  '12:00',
                                  style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold),
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Icon(
                                  Icons.wb_sunny,
                                  size: 30,
                                ),
                                SizedBox(
                                  height: 10,
                                ),
                                Text('280.84°K'),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  const Text(
                    'Additional Information',
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      InfoColumn(
                        icon: Icons.water_drop,
                        label: 'Humidity',
                        value: '$humidity%',
                      ),
                      InfoColumn(
                        icon: Icons.air,
                        label: 'Wind Speed',
                        value: '${windSpeed.toStringAsFixed(1)} km/h',
                      ),
                      InfoColumn(
                        icon: Icons.speed,
                        label: 'Pressure',
                        value: '$pressure hPa',
                      ),
                    ],
                  ),
                ],
              ),
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}

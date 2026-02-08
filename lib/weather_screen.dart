import 'dart:convert';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:weather_app/hourly_weather_card.dart';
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
        'https://api.openweathermap.org/data/2.5/forecast?q=$cityName,uk&APPID=$openWeatherMapApiKey&units=metric'));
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
            final data = snapshot.data!;
            final temp = data['list'][0]['main']['temp'];
            final weather = data['list'][0]['weather'][0]['main'];
            final humidity = data['list'][0]['main']['humidity'];
            final windSpeed = data['list'][0]['wind']['speed'];
            final pressure = data['list'][0]['main']['pressure'];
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
                      itemCount: data['list'].length - 1,
                      itemBuilder: (context, index) {
                        final item = data['list'][index + 1];
                        final weather = item['weather'][0]['main'];
                        final time = DateTime.parse(item['dt_txt']);
                        return HourlyWeatherCard(
                          time: DateFormat.Hm().format(time),
                          icon: weather == "Clouds" || weather == "Rain"
                              ? Icons.cloud
                              : Icons.wb_sunny,
                          temperature: "${item['main']['temp']}°K",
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

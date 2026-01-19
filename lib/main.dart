import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:folder/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:folder/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:folder/views/home_view.dart';

void main() {
  runApp(const WeatherApp());
}

final dio = Dio();

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWeatherCubit(),
      child: Builder(
        builder: (context) => BlocBuilder<GetWeatherCubit, WeatherStates>(
          builder: (context, state) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: ThemeData(
                primarySwatch: getThemeColor(
                  BlocProvider.of<GetWeatherCubit>(context,
                  ).weatherModel?.weatherCondition,
                    
                ),
              ),
              home: const HomeView(),
            );
          },
        ),
      ),
    );
  }
}

MaterialColor getThemeColor(String? condition) {
  if (condition == null) {
    return Colors.green;
  }
  switch (condition) {
    case 'Sunny':
    case 'Clear':
      return Colors.orange; // Sunny/Clear
    case 'Partly cloudy':
      return Colors.yellow; // Partly Cloudy
    case 'Cloudy':
    case 'Overcast':
      return Colors.grey; // Cloudy/Overcast
    case 'Mist':
    case 'Fog':
      return Colors.blueGrey; // Mist/Fog
    case 'Patchy rain possible':
    case 'Light rain':
      return Colors.lightBlue; // Patchy rain possible / Light rain
    case 'Moderate rain':
    case 'Heavy rain':
    case 'Heavy rain at times':
      return Colors.blue; // Moderate/Heavy rain
    case 'Thundery outbreaks possible':
      return Colors.deepPurple; // Thunderstorms
    case 'Blizzard':
    case 'Heavy snow':
    case 'Patchy heavy snow':
      return Colors.lightBlue; // Blizzard/Heavy snow
    case 'Ice pellets':
    case 'Sleet':
      return Colors.brown; // Ice pellets/Sleet
    case 'Patchy light snow':
    case 'Light snow':
      return Colors.lightBlue; // Light snow
    case 'Freezing drizzle':
    case 'Heavy freezing drizzle':
      return Colors.blue; // Drizzle conditions
    default:
      return Colors.green; // Default for unknown conditions
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:folder/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:folder/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:folder/views/search_view.dart';
import 'package:folder/widget/no_weather_body.dart';
import 'package:folder/widget/weather_info_body.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Weather App'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) {
                    return SearchView();
                  },
                ),
              );
            },

            icon: Icon(Icons.search_rounded),
          ),
        ],
      ),
      body:  BlocBuilder< GetWeatherCubit, WeatherStates>(
        builder: (context, state) {
         if(state is WeatherInitialState){
          return const NoWeatherBody();
         } else if(state is WeatherLoadingState){
          return  WeatherInfoBody(weather:state.weatherModel);
         } else {
          return Center(child: Text('Error fetching weather data'));
         }
        },
      ),
    );
  }
}

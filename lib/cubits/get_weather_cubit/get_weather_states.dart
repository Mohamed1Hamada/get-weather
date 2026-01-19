import 'package:folder/models/weather_model.dart';

class WeatherStates {}

class WeatherInitialState extends WeatherStates {}

class WeatherLoadingState extends WeatherStates {
  final  WeatherModel weatherModel; 
  WeatherLoadingState( this.weatherModel);
}

class WeatherFailureState extends WeatherStates {
  final String massegeError ;

  WeatherFailureState(this.massegeError);
}

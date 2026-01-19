import 'package:dio/dio.dart';
import 'package:folder/models/weather_model.dart';

class WeatherService {
  final Dio dio;
  final String baseUrl = 'https://api.weatherapi.com/v1';
  final String apiKey = '893b6883d88a4ae286d191958251711';

  WeatherService(this.dio);

  Future<WeatherModel> getCurrentWeather({
    required final String cityName,
  }) async {
    try {
      Response response = await dio.get(
        '$baseUrl/forecast.json?key=$apiKey&q=$cityName&days=1',
      );
      WeatherModel weatherModel = WeatherModel.fromJson(response.data);

      return weatherModel;
    } on DioException catch (e) {
      final String massegeError =
          e.response?.data['error']['massege'] ?? 'oops there was an error';
      throw Exception(massegeError);
    } catch (e) {
      throw Exception('try later');
    }
  }
}

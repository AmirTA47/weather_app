import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:weather_app/models/weather_models.dart';

class WeatherServices {
  final Dio dio;
  final String baseUrl = 'https://api.weatherapi.com/v1';
  final String apiKey = '3cc5914c93974bd69d3102858251308';
  WeatherServices(this.dio);
  Future<WeatherModels> getCurrentWeather({required String cityName}) async {
    try {
      Response response =
          await dio.get('$baseUrl/forecast.json?key=$apiKey&q=$cityName&days=1');
      WeatherModels weatherModel = WeatherModels.fromJson(response.data);
      return weatherModel;
    } on DioException catch (e) {
      // "!"  بتقول انه مستحيل يجي ب null علشان كده مستخدمنهاش
      final String errorMessage =
          e.response?.data['error']['message'] ?? 'Oops ,Try Later';
      throw Exception(errorMessage);
    } catch (e) {
      log(e.toString());
      throw Exception('Oops Try Later');
    }
  }
}

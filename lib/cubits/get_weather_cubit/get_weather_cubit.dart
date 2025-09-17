import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_states.dart';

import '../../models/weather_models.dart';
import '../../services/weather_services.dart';

class GetWeatherCubit extends Cubit<WeatherState> {
  GetWeatherCubit() : super(NoWeatherState(),);
   WeatherModels? weatherModel; // الطريقة التانية لبعت البيانات
  getCurrentWeather(cityName) async {
    try {
     weatherModel =
          await WeatherServices(Dio()).getCurrentWeather(cityName: cityName);
      emit(LoadedStates(weatherModel!)); // معناها يبعت ال ستيت لل  يو اي
    } catch (e) {
      emit(FailureState());
    }
  }
}

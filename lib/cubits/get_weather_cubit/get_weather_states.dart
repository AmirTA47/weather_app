import 'package:weather_app/models/weather_models.dart';

class WeatherState {}

class NoWeatherState extends WeatherState {}

class LoadedStates extends WeatherState {
  final WeatherModels weatherModel;

 LoadedStates(this.weatherModel);
  // الطريقة الاوولي لبعت البيانات عن طريق ستيت
}

class FailureState extends WeatherState {}
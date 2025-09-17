class WeatherModels {
  final String cityName;
  final DateTime time;// علشان اخده كوقت مش استرينج
  final String image;
  final double temperature;
  final double maxTemp;
  final double minTemp;
  final String weatherCondition;
  WeatherModels({
    required this.cityName,
    required this.time,
    required this.image,
    required this.temperature,
    required this.maxTemp,
    required this.minTemp,
    required this.weatherCondition,
  });
  factory WeatherModels.fromJson(json) {
    return WeatherModels(
        cityName: json["location"]["name"],
        time: DateTime.parse(json['current']["last_updated"]),
        image: json['forecast']['forecastday'][0]['day']['condition']['icon'],
        temperature: json['forecast']['forecastday'][0]['day']['avgtemp_c'],
        maxTemp: json['forecast']['forecastday'][0]['day']['maxtemp_c'],
        minTemp: json['forecast']['forecastday'][0]['day']['mintemp_c'],
        weatherCondition: json['forecast']['forecastday'][0]['day']['condition']
            ['text']);
  }

}

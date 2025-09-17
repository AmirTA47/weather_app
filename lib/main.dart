import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_states.dart';
import 'package:weather_app/views/home_view.dart';

void main() {
  runApp(WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => GetWeatherCubit(),
      child: Builder(
        builder: (context) => BlocBuilder<GetWeatherCubit, WeatherState>(
          builder: (context, state) {
            return MaterialApp(
              theme: ThemeData(
                primarySwatch: getThemeColor(
                  BlocProvider.of<GetWeatherCubit>(context)
                      .weatherModel
                      ?.weatherCondition,
                ),
              ),
              debugShowCheckedModeBanner: false,
              home: HomeView(),
            );
          },
        ),
      ),
    );
  }
}

MaterialColor getThemeColor(String? condition) {
  if (condition == null) {
    return Colors.blueGrey;
  }
  switch (condition.toLowerCase()) {
    case 'sunny':
    case 'clear':
      return Colors.orange;

    case 'partly cloudy':
      return Colors.lightBlue;

    case 'cloudy':
    case 'overcast':
      return Colors.blueGrey;

    case 'mist':
    case 'fog':
    case 'freezing fog':
      return Colors.teal;

    case 'patchy rain possible':
    case 'patchy light drizzle':
    case 'light drizzle':
    case 'patchy light rain':
    case 'light rain':
    case 'light rain shower':
      return Colors.blue;

    case 'moderate rain at times':
    case 'moderate rain':
    case 'moderate or heavy rain shower':
      return Colors.indigo;

    case 'heavy rain at times':
    case 'heavy rain':
    case 'torrential rain shower':
      return Colors.deepPurple;

    case 'thundery outbreaks possible':
    case 'patchy light rain with thunder':
    case 'moderate or heavy rain with thunder':
      return Colors.deepOrange;

    case 'patchy snow possible':
    case 'patchy light snow':
    case 'light snow':
    case 'light snow showers':
      return Colors.cyan;

    case 'moderate snow':
    case 'patchy moderate snow':
    case 'patchy heavy snow':
    case 'heavy snow':
    case 'moderate or heavy snow showers':
      return Colors.indigo;

    case 'blowing snow':
    case 'blizzard':
      return Colors.blueGrey;

    case 'patchy sleet possible':
    case 'light sleet':
    case 'light sleet showers':
      return Colors.lightBlue;

    case 'moderate or heavy sleet':
    case 'moderate or heavy sleet showers':
      return Colors.indigo;

    case 'ice pellets':
    case 'light showers of ice pellets':
    case 'moderate or heavy showers of ice pellets':
      return Colors.teal;

    default:
      return Colors.blueGrey;
  }
}

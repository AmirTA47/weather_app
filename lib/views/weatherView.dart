import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/main.dart';
import 'package:weather_app/models/weather_models.dart';
import 'search_view.dart';

class Weatherview extends StatelessWidget {
  Weatherview({super.key});
  @override
  Widget build(BuildContext context) {
    WeatherModels weatherModel =
        BlocProvider.of<GetWeatherCubit>(context).weatherModel!;
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        elevation: 5.0,
        toolbarHeight: 60,
        backgroundColor: Color(0xff1f1f3d),
        title: Text(
          'Weather Information',
          style: TextStyle(
              color: Colors.orange, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            color: Colors.white,
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (buildcontext) {
                  return SearchView();
                }),
              );
            },
            icon: Icon(Icons.search),
          )
        ],
      ),
      body: Center(
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          decoration: BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                getThemeColor(weatherModel.weatherCondition),
                 getThemeColor(weatherModel.weatherCondition)[300]!,
                 getThemeColor(weatherModel.weatherCondition)[200]!,
                 getThemeColor(weatherModel.weatherCondition)[100]!
                ]),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              children: [
                Text(
                  weatherModel.cityName, // اسم المدينة
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontSize: 20),
                ),
                SizedBox(
                  height: 30,
                ),
                Text(
                  "Updated at : ${weatherModel.time.hour}:${weatherModel.time.minute}",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 43, 43, 43),
                    fontSize: 17,
                  ),
                ),
                SizedBox(
                  height: 30,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Image.network(
                          width: 80, height: 60, "https:${weatherModel.image}"),
                      Text(
                        "${weatherModel.temperature}",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                            fontSize: 20),
                      ),
                      Column(
                        children: [
                          Text(
                            "Max Temp : ${weatherModel.maxTemp.round()}",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: const Color.fromARGB(255, 43, 43, 43),
                                fontSize: 17),
                          ),
                          Text(
                            "Min Temp :  ${weatherModel.minTemp.round()}",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: const Color.fromARGB(255, 43, 43, 43),
                                fontSize: 17),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                SizedBox(
                  height: 30,
                ),
                Text(
                  weatherModel.weatherCondition,
                  style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontSize: 22),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

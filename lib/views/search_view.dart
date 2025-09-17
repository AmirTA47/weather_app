import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1e1e2e),
      appBar: AppBar(
        toolbarHeight: 50,
        backgroundColor: Color(0xff1e1e3d),
        iconTheme: IconThemeData(color: Colors.white, size: 20),
        title: Text(
          'Search A City',
          style: TextStyle(
              color: Colors.orange, fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body: Container(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        decoration: BoxDecoration(color: Colors.grey[400]),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              onSubmitted: (value) async {
                showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (context) => Center(
                          child: CircularProgressIndicator(
                            color: Colors.black,
                          ),
                        ));
                var getWeatherFromCubit =
                    BlocProvider.of<GetWeatherCubit>(context);
                await getWeatherFromCubit.getCurrentWeather(value);
                Navigator.pop(context);
                Navigator.pop(context);
              },
              style: TextStyle(color: Colors.black),
              cursorColor: Colors.white,
              decoration: InputDecoration(
                  contentPadding:
                      EdgeInsets.symmetric(vertical: 20, horizontal: 15),
                  suffixIcon: Icon(
                    Icons.search,
                    color: Colors.deepOrange,
                  ),
                  label: Text(
                    'Search',
                    style: TextStyle(color: Colors.deepOrange),
                  ),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12)),
                  hintText: 'Enter City Name',
                  hintStyle: TextStyle(fontSize: 12, color: Colors.blueGrey)),
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:weather_app/views/search_view.dart';

// ignore: camel_case_types
class No_Weather_Widget extends StatelessWidget {
  const No_Weather_Widget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 50,
        backgroundColor: Color(0xff1f1f3d),
        title: Text(
          'Weather',
          style: TextStyle(
              color: Colors.orange, fontSize: 18, fontWeight: FontWeight.bold),
        ),
        actions: [
          // تحط جواها مجموعة من الايقون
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
      body: Container(
        decoration: BoxDecoration(color: Colors.grey[400]),
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'there is no weather 😔 Start​',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold),
              ),
              Text(
                'Searching Now 🔎​ ​',
                style: TextStyle(
                    color: Colors.black,
                    fontSize: 18,
                    fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

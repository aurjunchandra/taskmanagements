import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {

  Future<void> geoCoding(String city)async {
    final url = Uri.parse('https://geocoding-api.open-meteo.com/v1/search?name=$city&count=1&language=en&format=json');
    final response = await http.get(url);
    print(response.body);
  }

  @override
  void initState() {
    // TODO: implement initState
    geoCoding("Dhaka");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
              begin: Alignment.topCenter,
              end:Alignment.bottomCenter,
              colors: [
            Colors.blueAccent,
          // Colors.blue,
            Colors.lightBlue,
            Colors.lightBlueAccent,
            Colors.white
          ])
        ),
        //SizedBox(height: 10,),
        child: SafeArea(
          child: ListView(
            padding: EdgeInsets.all(15),
            children: [
              SizedBox(height: 10,),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      style: TextStyle(color: Colors.white70),
                      decoration:InputDecoration(
                        labelText: 'Enter city (e.g. Dhaka)',
                        labelStyle: TextStyle(color: Colors.white),
                        border: OutlineInputBorder(
                          //borderRadius: BorderRadius.all(10),
                          borderSide: BorderSide(color: Colors.white)
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white)
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.white)
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10,),
                  FilledButton(onPressed: (){}, child: Text('Search'),
                      style: FilledButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black
                      )
                    )
                ],
              ),
              SizedBox(height: 10,),
              Column(
                children: [
                  Text('My Location', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.white),),
                  Text('Current Location', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.white),),
                  Text('36°C', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 100, color: Colors.white),),
                  Text('Cloud', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Colors.white),),
                ],
              ),
              SizedBox(height: 15,),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text('Wind 18 kmps'),
                ),
              ),
              SizedBox(height: 15,),
              Card(
                child: Column(
                  children: [
                    Text('1.00'),
                    Icon(Icons.cloud),
                    Text('36°C')
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

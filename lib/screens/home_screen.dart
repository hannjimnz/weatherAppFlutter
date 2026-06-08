import 'package:flutter/material.dart';
import '../models/weather.dart';
import '../services/weather_service.dart';

class HomeScreen extends StatefulWidget{
  const HomeScreen ({super.key});

  @override 
  State<HomeScreen> createState() => _HomeScreenState();

  
}

class _HomeScreenState extends State<HomeScreen> {
  final WeatherService weatherService = WeatherService();
  Weather? weather;

  Future <void> loadWeather() async{
    try {
      final data =
       await weatherService.getWeather("Guadalajara");

      setState((){
        weather = data;
      });
    }catch(e){
      print(e);
    }
  }
  @override 
  void initState(){
    super.initState();
    loadWeather();
  }

  @override 
  Widget build(BuildContext context){
    if(weather == null){

    
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
    }
     return Scaffold(
    appBar: AppBar(
      title: const Text("Weather app"),
    ),
    body: Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.blue,
            Color.fromARGB(255, 65, 190, 190),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            weather!.city,
            style: const TextStyle(
              fontSize: 32,
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Text(
            "${weather!.temperatura.toStringAsFixed(0)} °C",
            style: const TextStyle(
              fontSize: 70,
              color: Colors.white,
              fontWeight: FontWeight.bold,

            ),

          ),
          Text(
            weather!.description,
            style: const TextStyle(
              fontSize: 22,
              color: Colors.white,

            ),
          ),
          const SizedBox(height: 40),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    "Humedad: ${weather!.humidity}%",
                  ),

                  SizedBox(height: 10),
                  Text(
                    "Viento: ${weather!.windSpeed} km/h",
                  ),
                ],
              ),
            ),
          )
        ],
        
      ),
    ),
  );
}
  
 
  
}
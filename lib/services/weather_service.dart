import 'dart:convert';

import 'package:http/http.dart' as http;
import '../models/weather.dart';

class WeatherService {
  static const String apiKey = 'TU_API_KEY'; //aqui pondremos la api

  Future <Weather> getWeather(String city) async{
    final url = 'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric';
    final response =await http.get(Uri.parse(url));

    if (response.statusCode == 200){
      final data = jsonDecode(response.body);
      return Weather.fromJson(data);

    }else{
      throw Exception("Error al obtener el clima");
    }

  }
}

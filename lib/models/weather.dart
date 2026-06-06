//creamos nuestra clase clima 

class Weather{
  final String city;
  final double temperatura;
  final int humidity;
  final double windSpeed;
  final String description;

  Weather({
    required this.city,
    required this.temperatura,
    required this.humidity, 
    required this.windSpeed, 
    required this.description
  });
  //sirve para crear objetos a partir de datos externos, en este caso json
  factory Weather.fromJson(Map<String, dynamic> json){
    return Weather(
      city: json['name'],
      temperatura: json['main']['temp'].toDouble(),
      humidity: json['main']['humidity'],
      windSpeed: json['wind']['speed'].toDouble(),
      description: json['weather'][0]['description'],

    );
  }
}
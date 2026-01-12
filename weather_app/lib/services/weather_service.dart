import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/weather.dart';

class WeatherService {
  //Static Constant -
  static const String apikey ='01d7048f65d23645aafa17dcd1103177';
  static const String baseUrl ='http://api.openweathermap.org/data/2.5/weather';

  static Future<Weather> getWeather(String cityName) async {
    try {
      String url = '$baseUrl?q=$cityName&appid=$apikey&units=metric';


      if (kIsWeb) {
        url = '$baseUrl?q=$cityName&appid=$apikey&units=metric';

      }
      
      if (response.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(response.body);
        return Weather.fromJson(data);
      }
      else if (response.statuscode == 404) {
        throw Exception('City not found.pls check the spelling');
      }
      else {
        throw Exception('failed to load weather. Status: $(response.statusCode)');
      }
    }
  }
}
class WeatherModel {
  final String cityName;
  final double temp;
  final String mainCondition;
  final String description;
  final String iconCode;
  final int humidity;
  final double windSpeed;
  final String? dtTxt;
  final double lat;
  final double lon;

  WeatherModel({
    required this.cityName,
    required this.temp,
    required this.mainCondition,
    required this.description,
    required this.iconCode,
    required this.humidity,
    required this.windSpeed,
    this.dtTxt,
    required this.lat,
    required this.lon,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      cityName: json['name'],
      temp: (json['main']['temp'] as num).toDouble(),
      mainCondition: json['weather'][0]['main'],
      description: json['weather'][0]['description'],
      iconCode: json['weather'][0]['icon'],
      humidity: json['main']['humidity'],
      windSpeed: (json['wind']['speed'] as num).toDouble(),
      dtTxt: json['dt_txt'],
      lat: (json['coord']['lat'] as num).toDouble(),
      lon: (json['coord']['lon'] as num).toDouble(),
    );
  }

    Map<String, dynamic> toJson() {
    return {
      'cityName': cityName,
      'temp': temp,
      'mainCondition': mainCondition,
      'description': description,
      'iconCode': iconCode,
      'humidity': humidity,
      'windSpeed': windSpeed,
      'dt_txt': dtTxt,
    };
  }
}
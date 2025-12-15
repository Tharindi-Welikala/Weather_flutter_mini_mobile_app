class ForecastItem {
  final DateTime date;
  final double temp;

  ForecastItem({
    required this.date,
    required this.temp,
  });

  factory ForecastItem.fromJson(Map<String, dynamic> json) {
    return ForecastItem(
      date: DateTime.parse(json['dt_txt']),
      temp: (json['main']['temp'] as num).toDouble(),
    );
  }
}
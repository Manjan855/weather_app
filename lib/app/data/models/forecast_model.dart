class ForecastItemModel {
  final int dt;
  final double temperature;
  final double tempMin;
  final double tempMax;
  final String condition;
  final String description;
  final String iconCode;
  final int humidity;
  final double windSpeed;
  final double pop; // probability of precipitation

  ForecastItemModel({
    required this.dt,
    required this.temperature,
    required this.tempMin,
    required this.tempMax,
    required this.condition,
    required this.description,
    required this.iconCode,
    required this.humidity,
    required this.windSpeed,
    required this.pop,
  });

  factory ForecastItemModel.fromJson(Map<String, dynamic> json) {
    return ForecastItemModel(
      dt: json['dt'],
      temperature: json['main']['temp'].toDouble(),
      tempMin: json['main']['temp_min'].toDouble(),
      tempMax: json['main']['temp_max'].toDouble(),
      condition: json['weather'][0]['main'],
      description: json['weather'][0]['description'],
      iconCode: json['weather'][0]['icon'],
      humidity: json['main']['humidity'],
      windSpeed: json['wind']['speed'].toDouble(),
      pop: (json['pop'] ?? 0).toDouble(),
    );
  }
}

class ForecastModel {
  final List<ForecastItemModel> items;
  ForecastModel({required this.items});

  factory ForecastModel.fromJson(Map<String, dynamic> json) {
    return ForecastModel(
      items: (json['list'] as List)
          .map((item) => ForecastItemModel.fromJson(item))
          .toList(),
    );
  }
}

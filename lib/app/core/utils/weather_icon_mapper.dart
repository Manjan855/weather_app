class WeatherIconMapper {
  static String getAnimation(String condition) {
    // Map weather conditions to OpenWeatherMap icon codes
    final c = condition.toLowerCase();
    if (c.contains('clear') || c.contains('sunny')) return '01d';
    if (c.contains('cloud')) return '04d';
    if (c.contains('rain') || c.contains('drizzle')) return '09d';
    if (c.contains('snow')) return '13d';
    if (c.contains('thunder') || c.contains('storm')) return '11d';
    if (c.contains('mist') || c.contains('fog')) return '50d';
    return '01d'; // default sunny
  }

  static String getIconUrl(String iconCode) {
    return 'https://openweathermap.org/img/wn/$iconCode@2x.png';
  }
}

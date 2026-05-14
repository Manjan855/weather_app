import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:weather_app/presentation/bloc/weather/weather_block.dart';

import 'package:weather_app/presentation/bloc/weather/weather_event.dart';
import 'package:weather_app/presentation/bloc/weather/weather_state.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> fadeAnimation;
  late final Animation<Offset> slideAnimation;

  // ── Settings State ───────────────────────────
  bool _isDarkMode = false;
  bool _notificationsOn = true;
  String _selectedUnit = 'Celsius'; // or 'Fahrenheit'
  String _selectedLanguage = 'English';
  String _selectedRefreshRate = 'Every 30 min';

  final List<String> _languages = [
    'English',
    'Nepali',
    'Hindi',
    'Spanish',
    'French',
  ];
  final List<String> _refreshRates = [
    'Every 15 min',
    'Every 30 min',
    'Every 1 hour',
    'Every 3 hours',
  ];

  @override
  void initState() {
    super.initState();
    _loadPreferences();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // ── Load saved preferences ───────────────────
  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _isDarkMode = prefs.getBool('darkMode') ?? false;
      _notificationsOn = prefs.getBool('notifications') ?? true;
      _selectedUnit = prefs.getString('unit') ?? 'Celsius';
      _selectedLanguage = prefs.getString('language') ?? 'English';
      _selectedRefreshRate = prefs.getString('refreshRate') ?? 'Every 30 min';
    });
  }

  // ── Save a preference ────────────────────────
  Future<void> _savePref(String key, dynamic value) async {
    final prefs = await SharedPreferences.getInstance();
    if (value is bool) await prefs.setBool(key, value);
    if (value is String) await prefs.setString(key, value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background gradient
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color(0xff1a1a2e),
                  Color(0xff16213e),
                  Color(0xff0f3460),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          SafeArea(
            child: FadeTransition(
              opacity: fadeAnimation,
              child: SlideTransition(
                position: slideAnimation,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── Weather Summary Card ─────────────────
                      _WeatherSummaryCard(),
                      const SizedBox(height: 24),

                      // ── Section: Units ───────────────────────
                      _sectionTitle('⚙️  Preferences'),
                      const SizedBox(height: 10),

                      // Temperature Unit Toggle
                      _SettingCard(
                        icon: Icons.thermostat,
                        title: 'Temperature Unit',
                        subtitle: _selectedUnit,
                        trailing: ToggleButtons(
                          borderRadius: BorderRadius.circular(12),
                          selectedColor: Colors.white,
                          fillColor: Colors.blueAccent,
                          color: Colors.white60,
                          borderColor: Colors.white24,
                          selectedBorderColor: Colors.blueAccent,
                          isSelected: [
                            _selectedUnit == 'Celsius',
                            _selectedUnit == 'Fahrenheit',
                          ],
                          onPressed: (index) {
                            setState(() {
                              _selectedUnit = index == 0
                                  ? 'Celsius'
                                  : 'Fahrenheit';
                            });
                            _savePref('unit', _selectedUnit);
                            // Reload weather with new unit
                            context.read<WeatherBloc>().add(
                              LoadWeatherByLocation(),
                            );
                          },
                          children: const [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Text('°C'),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Text('°F'),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Dark Mode Toggle
                      _SwitchCard(
                        icon: Icons.dark_mode,
                        title: 'Dark Mode',
                        subtitle: 'Change app appearance',
                        value: _isDarkMode,
                        onChanged: (val) {
                          setState(() => _isDarkMode = val);
                          _savePref('darkMode', val);
                          // TODO: connect to ThemeCubit when implemented
                        },
                      ),
                      const SizedBox(height: 10),

                      // Notifications Toggle
                      _SwitchCard(
                        icon: Icons.notifications_active,
                        title: 'Weather Alerts',
                        subtitle: 'Get notified on severe weather',
                        value: _notificationsOn,
                        onChanged: (val) {
                          setState(() => _notificationsOn = val);
                          _savePref('notifications', val);
                        },
                      ),
                      const SizedBox(height: 10),

                      // Language Dropdown
                      _DropdownCard(
                        icon: Icons.language,
                        title: 'Language',
                        value: _selectedLanguage,
                        items: _languages,
                        onChanged: (val) {
                          setState(() => _selectedLanguage = val!);
                          _savePref('language', val!);
                        },
                      ),
                      const SizedBox(height: 10),

                      // Refresh Rate Dropdown
                      _DropdownCard(
                        icon: Icons.refresh,
                        title: 'Auto Refresh',
                        value: _selectedRefreshRate,
                        items: _refreshRates,
                        onChanged: (val) {
                          setState(() => _selectedRefreshRate = val!);
                          _savePref('refreshRate', val!);
                        },
                      ),

                      const SizedBox(height: 24),

                      // ── Section: Location ────────────────────
                      _sectionTitle('📍  Location'),
                      const SizedBox(height: 10),

                      _TapCard(
                        icon: Icons.my_location,
                        title: 'Use Current Location',
                        subtitle: 'Auto-detect your GPS location',
                        onTap: () {
                          context.read<WeatherBloc>().add(
                            LoadWeatherByLocation(),
                          );
                          _showSnack(context, '📍 Fetching your location...');
                        },
                      ),
                      const SizedBox(height: 10),

                      _TapCard(
                        icon: Icons.search,
                        title: 'Search a City',
                        subtitle: 'Get weather for any location',
                        onTap: () => _showCitySearchDialog(context),
                      ),

                      const SizedBox(height: 24),

                      // ── Section: About ───────────────────────
                      _sectionTitle('ℹ️  About'),
                      const SizedBox(height: 10),

                      _TapCard(
                        icon: Icons.info_outline,
                        title: 'App Version',
                        subtitle: 'v1.0.0 — Powered by OpenWeatherMap',
                        onTap: () {},
                      ),
                      const SizedBox(height: 10),

                      _TapCard(
                        icon: Icons.feedback_outlined,
                        title: 'Send Feedback',
                        subtitle: 'Help us improve the app',
                        onTap: () =>
                            _showSnack(context, '📧 Feedback sent! Thank you.'),
                      ),
                      const SizedBox(height: 10),

                      _TapCard(
                        icon: Icons.privacy_tip_outlined,
                        title: 'Privacy Policy',
                        subtitle: 'Read our data usage policy',
                        onTap: () {},
                      ),

                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ── Section Title ────────────────────────────
  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.white70,
        fontSize: 13,
        fontWeight: FontWeight.w600,
        letterSpacing: 1.2,
      ),
    );
  }

  // ── City Search Dialog ───────────────────────
  void _showCitySearchDialog(BuildContext context) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xff1a1a2e),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Search City', style: TextStyle(color: Colors.white)),
        content: TextField(
          controller: controller,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: 'e.g. London, Tokyo, Paris',
            hintStyle: const TextStyle(color: Colors.white38),
            filled: true,
            fillColor: Colors.white10,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            prefixIcon: const Icon(Icons.search, color: Colors.white54),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Cancel',
              style: TextStyle(color: Colors.white54),
            ),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onPressed: () {
              final city = controller.text.trim();
              if (city.isNotEmpty) {
                context.read<WeatherBloc>().add(LoadWeatherByCity(city));
                Navigator.pop(context);
                _showSnack(context, '🔍 Loading weather for $city...');
              }
            },
            child: const Text('Search'),
          ),
        ],
      ),
    );
  }

  void _showSnack(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.blueAccent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// WEATHER SUMMARY CARD (top of profile)
// ─────────────────────────────────────────────
class _WeatherSummaryCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WeatherBloc, WeatherState>(
      builder: (context, state) {
        if (state is WeatherLoaded) {
          final w = state.weather;
          return Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              color: Colors.white.withValues(alpha: 0.08),
              border: Border.all(color: Colors.white.withValues(alpha: 0.15)),
            ),
            child: Row(
              children: [
                // Location icon
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.blueAccent.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(
                    Icons.location_on,
                    color: Colors.blueAccent,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 16),
                // City + weather info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${w.cityName}, ${w.country}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${w.temperature.round()}°  •  ${w.description}',
                        style: const TextStyle(
                          color: Colors.white60,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'H:${w.tempMax.round()}°  L:${w.tempMin.round()}°  💧${w.humidity}%',
                        style: const TextStyle(
                          color: Colors.white38,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                // Big temperature
                Text(
                  '${w.temperature.round()}°',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.w200,
                  ),
                ),
              ],
            ),
          );
        }
        // Placeholder when no data yet
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            color: Colors.white.withValues(alpha: .05),
            border: Border.all(color: Colors.white12),
          ),
          child: const Row(
            children: [
              Icon(Icons.location_off, color: Colors.white38),
              SizedBox(width: 12),
              Text(
                'No location data yet',
                style: TextStyle(color: Colors.white38),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ─────────────────────────────────────────────
// REUSABLE CARD WIDGETS
// ─────────────────────────────────────────────
class _SettingCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget trailing;

  const _SettingCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Colors.white.withValues(alpha: 0.07),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70, size: 22),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
          trailing,
        ],
      ),
    );
  }
}

class _SwitchCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SwitchCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Colors.white.withValues(alpha: 0.07),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70, size: 22),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.white38, fontSize: 11),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeThumbColor: Colors.blueAccent,
          ),
        ],
      ),
    );
  }
}

class _DropdownCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  const _DropdownCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        color: Colors.white.withValues(alpha: 0.07),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white70, size: 22),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
          DropdownButton<String>(
            value: value,
            dropdownColor: const Color(0xff1a1a2e),
            style: const TextStyle(color: Colors.white, fontSize: 13),
            underline: const SizedBox(),
            icon: const Icon(Icons.keyboard_arrow_down, color: Colors.white54),
            items: items
                .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                .toList(),
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}

class _TapCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _TapCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          color: Colors.white.withValues(alpha: 0.07),
          border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.white70, size: 22),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  Text(
                    subtitle,
                    style: const TextStyle(color: Colors.white38, fontSize: 11),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: Colors.white30,
              size: 14,
            ),
          ],
        ),
      ),
    );
  }
}

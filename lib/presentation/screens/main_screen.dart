import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/mood_provider.dart';
import '../providers/settings_provider.dart';
import '../widgets/custom_bottom_nav.dart';
import 'home/home_screen_new.dart';
import 'statistics/statistics_screen_new.dart';
import 'mood/add_mood_screen_new.dart';
import 'exercises/exercises_screen_new.dart';
import 'profile/profile_screen_new.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({Key? key}) : super(key: key);

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  
  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      HomeScreenNew(onNavigate: (index) {
        setState(() => _currentIndex = index);
      }),
      const StatisticsScreenNew(),
      const AddMoodScreenNew(),
      const ExercisesScreenNew(),
      const ProfileScreenNew(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: CustomBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
        },
      ),
      extendBody: true,
    );
  }
}

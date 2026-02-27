// Экран упражнений и техник релаксации
import 'package:flutter/material.dart';
import 'dart:async';

class ExercisesScreen extends StatelessWidget {
  const ExercisesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Упражнения'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildExerciseCard(
            context,
            title: 'Дыхательное упражнение',
            description: 'Успокойте свой разум с помощью глубокого дыхания',
            icon: Icons.air,
            color: const Color(0xFF4ECDC4),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const BreathingExerciseScreen(),
              ),
            ),
          ),
          const SizedBox(height: 16),
          _buildExerciseCard(
            context,
            title: 'Медитация',
            description: 'Практикуйте осознанность и медитацию',
            icon: Icons.self_improvement,
            color: const Color(0xFF6C63FF),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const MeditationScreen(),
              ),
            ),
          ),
          const SizedBox(height: 16),
          _buildExerciseCard(
            context,
            title: 'Позитивные аффирмации',
            description: 'Укрепите позитивное мышление',
            icon: Icons.lightbulb_outline,
            color: const Color(0xFFFF6584),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const AffirmationsScreen(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExerciseCard(
    BuildContext context, {
    required String title,
    required String description,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, size: 32, color: color),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}

// Экран дыхательного упражнения
class BreathingExerciseScreen extends StatefulWidget {
  const BreathingExerciseScreen({super.key});

  @override
  State<BreathingExerciseScreen> createState() => _BreathingExerciseScreenState();
}

class _BreathingExerciseScreenState extends State<BreathingExerciseScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isRunning = false;
  String _phase = 'Вдох';
  int _seconds = 4;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _startExercise() {
    setState(() => _isRunning = true);
    _breathingCycle();
  }

  void _stopExercise() {
    setState(() => _isRunning = false);
    _controller.stop();
  }

  Future<void> _breathingCycle() async {
    while (_isRunning) {
      // Вдох (4 секунды)
      setState(() {
        _phase = 'Вдох';
        _seconds = 4;
      });
      _controller.duration = const Duration(seconds: 4);
      _controller.forward(from: 0);
      await Future.delayed(const Duration(seconds: 4));
      if (!_isRunning) break;

      // Задержка (4 секунды)
      setState(() {
        _phase = 'Задержка';
        _seconds = 4;
      });
      await Future.delayed(const Duration(seconds: 4));
      if (!_isRunning) break;

      // Выдох (4 секунды)
      setState(() {
        _phase = 'Выдох';
        _seconds = 4;
      });
      _controller.reverse(from: 1);
      await Future.delayed(const Duration(seconds: 4));
      if (!_isRunning) break;

      // Пауза (2 секунды)
      setState(() {
        _phase = 'Пауза';
        _seconds = 2;
      });
      await Future.delayed(const Duration(seconds: 2));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Дыхательное упражнение'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Container(
                  width: 100 + (_controller.value * 100),
                  height: 100 + (_controller.value * 100),
                  decoration: BoxDecoration(
                    color: const Color(0xFF4ECDC4).withOpacity(0.3),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Container(
                      width: 80 + (_controller.value * 80),
                      height: 80 + (_controller.value * 80),
                      decoration: const BoxDecoration(
                        color: Color(0xFF4ECDC4),
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 48),
            Text(
              _phase,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 48),
            if (!_isRunning)
              ElevatedButton(
                onPressed: _startExercise,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 48,
                    vertical: 16,
                  ),
                ),
                child: const Text('Начать'),
              )
            else
              ElevatedButton(
                onPressed: _stopExercise,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 48,
                    vertical: 16,
                  ),
                ),
                child: const Text('Остановить'),
              ),
          ],
        ),
      ),
    );
  }
}

// Экран медитации
class MeditationScreen extends StatefulWidget {
  const MeditationScreen({super.key});

  @override
  State<MeditationScreen> createState() => _MeditationScreenState();
}

class _MeditationScreenState extends State<MeditationScreen> {
  int _duration = 5;
  int _remainingSeconds = 0;
  bool _isRunning = false;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startMeditation() {
    setState(() {
      _remainingSeconds = _duration * 60;
      _isRunning = true;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_remainingSeconds > 0) {
          _remainingSeconds--;
        } else {
          _stopMeditation();
        }
      });
    });
  }

  void _stopMeditation() {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
      _remainingSeconds = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    final minutes = _remainingSeconds ~/ 60;
    final seconds = _remainingSeconds % 60;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Медитация'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.self_improvement,
                size: 100,
                color: Color(0xFF6C63FF),
              ),
              const SizedBox(height: 48),
              if (!_isRunning) ...[
                const Text(
                  'Выберите длительность',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                Slider(
                  value: _duration.toDouble(),
                  min: 1,
                  max: 30,
                  divisions: 29,
                  label: '$_duration мин',
                  onChanged: (value) {
                    setState(() {
                      _duration = value.toInt();
                    });
                  },
                ),
                Text(
                  '$_duration минут',
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(height: 48),
                ElevatedButton(
                  onPressed: _startMeditation,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 48,
                      vertical: 16,
                    ),
                  ),
                  child: const Text('Начать медитацию'),
                ),
              ] else ...[
                Text(
                  '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}',
                  style: const TextStyle(
                    fontSize: 72,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF6C63FF),
                  ),
                ),
                const SizedBox(height: 48),
                ElevatedButton(
                  onPressed: _stopMeditation,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 48,
                      vertical: 16,
                    ),
                  ),
                  child: const Text('Завершить'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

// Экран аффирмаций
class AffirmationsScreen extends StatefulWidget {
  const AffirmationsScreen({super.key});

  @override
  State<AffirmationsScreen> createState() => _AffirmationsScreenState();
}

class _AffirmationsScreenState extends State<AffirmationsScreen> {
  final List<String> _affirmations = [
    'Я достоин(а) счастья и любви',
    'Я принимаю себя таким, какой я есть',
    'Я справляюсь с любыми трудностями',
    'Каждый день я становлюсь лучше',
    'Я контролирую свои мысли и эмоции',
    'Я благодарен(а) за этот день',
    'Я заслуживаю успеха и процветания',
    'Я наполняю мир позитивной энергией',
    'Я верю в себя и свои возможности',
    'Я выбираю быть счастливым(ой) сегодня',
  ];

  int _currentIndex = 0;

  void _nextAffirmation() {
    setState(() {
      _currentIndex = (_currentIndex + 1) % _affirmations.length;
    });
  }

  void _previousAffirmation() {
    setState(() {
      _currentIndex =
          (_currentIndex - 1 + _affirmations.length) % _affirmations.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Позитивные аффирмации'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.favorite,
                size: 80,
                color: Color(0xFFFF6584),
              ),
              const SizedBox(height: 48),
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(32),
                  child: Text(
                    _affirmations[_currentIndex],
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w500,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const SizedBox(height: 48),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: _previousAffirmation,
                    icon: const Icon(Icons.arrow_back),
                    iconSize: 32,
                  ),
                  const SizedBox(width: 32),
                  IconButton(
                    onPressed: _nextAffirmation,
                    icon: const Icon(Icons.arrow_forward),
                    iconSize: 32,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                '${_currentIndex + 1} из ${_affirmations.length}',
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

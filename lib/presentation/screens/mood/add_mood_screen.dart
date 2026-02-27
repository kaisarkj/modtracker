// Экран добавления записи настроения
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../providers/mood_provider.dart';
import '../../providers/auth_provider.dart';
import '../../../config/constants.dart';
import '../../../data/models/mood_entry_model.dart';
import '../../../config/responsive.dart';

class AddMoodScreen extends StatefulWidget {
  const AddMoodScreen({super.key});

  @override
  State<AddMoodScreen> createState() => _AddMoodScreenState();
}

class _AddMoodScreenState extends State<AddMoodScreen> {
  String? _selectedEmotion;
  double _intensity = 5.0;
  final _noteController = TextEditingController();
  final _tagController = TextEditingController();
  final List<String> _tags = [];
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();

  @override
  void dispose() {
    _noteController.dispose();
    _tagController.dispose();
    super.dispose();
  }

  Future<void> _saveMood() async {
    if (_selectedEmotion == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Пожалуйста, выберите эмоцию'),
          backgroundColor: Colors.orange,
        ),
      );
      return;
    }

    final authProvider = context.read<AuthProvider>();
    final moodProvider = context.read<MoodProvider>();

    final entryDateTime = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
      _selectedTime.hour,
      _selectedTime.minute,
    );

    final entry = MoodEntry(
      id: '',
      userId: authProvider.user!.id,
      emotion: _selectedEmotion!,
      intensity: _intensity.toInt(),
      note: _noteController.text.isNotEmpty ? _noteController.text : null,
      entryDate: _selectedDate,
      entryTime: entryDateTime,
      tags: _tags,
    );

    final success = await moodProvider.createMoodEntry(entry);

    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Настроение сохранено!'),
          backgroundColor: Colors.green,
        ),
      );
      context.pop();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(moodProvider.error ?? 'Ошибка сохранения'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  void _addTag() {
    final tag = _tagController.text.trim();
    if (tag.isNotEmpty && !_tags.contains(tag)) {
      setState(() {
        _tags.add(tag);
        _tagController.clear();
      });
    }
  }

  void _removeTag(String tag) {
    setState(() {
      _tags.remove(tag);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Записать настроение'),
        actions: [
          TextButton(
            onPressed: _saveMood,
            child: const Text('Сохранить'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(Responsive.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Выбор эмоции
            Text(
              'Как вы себя чувствуете?',
              style: TextStyle(
                fontSize: Responsive.sp(20),
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: Responsive.h(16)),
            _buildEmotionSelector(),
            SizedBox(height: Responsive.h(24)),

            // Интенсивность
            Card(
              child: Padding(
                padding: EdgeInsets.all(Responsive.w(16)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Интенсивность',
                          style: TextStyle(
                            fontSize: Responsive.sp(16),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          '${_intensity.toInt()}/10',
                          style: TextStyle(
                            fontSize: Responsive.sp(18),
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF6C63FF),
                          ),
                        ),
                      ],
                    ),
                    Slider(
                      value: _intensity,
                      min: 1,
                      max: 10,
                      divisions: 9,
                      label: _intensity.toInt().toString(),
                      onChanged: (value) {
                        setState(() {
                          _intensity = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: Responsive.h(16)),

            // Дата и время
            Card(
              child: Padding(
                padding: EdgeInsets.all(Responsive.w(16)),
                child: Column(
                  children: [
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.calendar_today),
                      title: const Text('Дата'),
                      trailing: Text(
                        '${_selectedDate.day}.${_selectedDate.month}.${_selectedDate.year}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      onTap: _selectDate,
                    ),
                    const Divider(),
                    ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.access_time),
                      title: const Text('Время'),
                      trailing: Text(
                        '${_selectedTime.hour.toString().padLeft(2, '0')}:${_selectedTime.minute.toString().padLeft(2, '0')}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      onTap: _selectTime,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: Responsive.h(16)),

            // Заметка
            Card(
              child: Padding(
                padding: EdgeInsets.all(Responsive.w(16)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Заметка (необязательно)',
                      style: TextStyle(
                        fontSize: Responsive.sp(16),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: Responsive.h(8)),
                    TextField(
                      controller: _noteController,
                      maxLines: 4,
                      decoration: const InputDecoration(
                        hintText: 'Опишите, что вы чувствуете...',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: Responsive.h(16)),

            // Теги
            Card(
              child: Padding(
                padding: EdgeInsets.all(Responsive.w(16)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Теги',
                      style: TextStyle(
                        fontSize: Responsive.sp(16),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: Responsive.h(8)),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _tagController,
                            decoration: const InputDecoration(
                              hintText: 'Добавить тег',
                              border: OutlineInputBorder(),
                            ),
                            onSubmitted: (_) => _addTag(),
                          ),
                        ),
                        SizedBox(width: Responsive.w(8)),
                        IconButton(
                          icon: const Icon(Icons.add),
                          onPressed: _addTag,
                        ),
                      ],
                    ),
                    if (_tags.isNotEmpty) ...[
                      SizedBox(height: Responsive.h(12)),
                      Wrap(
                        spacing: Responsive.w(8),
                        runSpacing: Responsive.w(8),
                        children: _tags
                            .map((tag) => Chip(
                                  label: Text(tag),
                                  onDeleted: () => _removeTag(tag),
                                ))
                            .toList(),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            SizedBox(height: Responsive.h(24)),

            // Кнопка сохранения
            Consumer<MoodProvider>(
              builder: (context, moodProvider, child) {
                return ElevatedButton(
                  onPressed: moodProvider.isLoading ? null : _saveMood,
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.all(Responsive.w(16)),
                  ),
                  child: moodProvider.isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          'Сохранить запись',
                          style: TextStyle(fontSize: Responsive.sp(16)),
                        ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmotionSelector() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        childAspectRatio: 1.0,
        crossAxisSpacing: Responsive.w(12),
        mainAxisSpacing: Responsive.w(12),
      ),
      itemCount: AppConstants.emotions.length,
      itemBuilder: (context, index) {
        final emotion = AppConstants.emotions[index];
        final isSelected = _selectedEmotion == emotion;
        final emoji = AppConstants.emotionEmojis[emotion] ?? '😊';
        final name = AppConstants.emotionNamesRu[emotion] ?? emotion;
        final color = Color(AppConstants.emotionColors[emotion] ?? 0xFF6C63FF);

        return InkWell(
          onTap: () {
            setState(() {
              _selectedEmotion = emotion;
            });
          },
          child: Card(
            elevation: isSelected ? 4 : 1,
            color: isSelected ? color.withOpacity(0.2) : null,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: isSelected
                  ? BorderSide(color: color, width: 2)
                  : BorderSide.none,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  emoji,
                  style: TextStyle(fontSize: Responsive.sp(40)),
                ),
                SizedBox(height: Responsive.h(8)),
                Text(
                  name,
                  style: TextStyle(
                    fontSize: Responsive.sp(12),
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

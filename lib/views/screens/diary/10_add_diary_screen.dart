import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:recovery_companion/controllers/diary_controller.dart';
import 'package:recovery_companion/config/theme_config.dart';

class AddDiaryScreen extends StatefulWidget {
  const AddDiaryScreen({super.key});

  @override
  State<AddDiaryScreen> createState() => _AddDiaryScreenState();
}

class _AddDiaryScreenState extends State<AddDiaryScreen> {
  final _formKey = GlobalKey<FormState>();
  double _moodLevel = 5;
  double _stressLevel = 5;
  String _selectedEmoji = '😊';
  final List<String> _selectedBehaviors = [];
  final _notesController = TextEditingController();

  final List<String> _emojiOptions = ['😊', '😐', '😢', '😠', '😰', '😴'];
  final List<String> _behaviorOptions = ['تمرين', 'تأمل', 'قراءة', 'نوم جيد', 'أكل صحي'];

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _saveDiary() async {
    if (_formKey.currentState!.validate()) {
      final success = await context.read<DiaryController>().addEntry(
        date: DateTime.now(),
        moodLevel: _moodLevel.toInt(),
        stressLevel: _stressLevel.toInt(),
        moodEmoji: _selectedEmoji,
        behaviors: _selectedBehaviors,
        notes: _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
      );

      if (!mounted) return;
      
      if (success) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تم حفظ اليومية بنجاح')),
        );
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إضافة يومية جديدة')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text('كيف كان مزاجك اليوم؟', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Slider(
              value: _moodLevel,
              min: 1,
              max: 10,
              divisions: 9,
              label: _moodLevel.toInt().toString(),
              onChanged: (value) => setState(() => _moodLevel = value),
            ),
            Text('المزاج: ${_moodLevel.toInt()}/10', textAlign: TextAlign.center),
            const SizedBox(height: 20),
            const Text('مستوى الضغط؟', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Slider(
              value: _stressLevel,
              min: 1,
              max: 10,
              divisions: 9,
              label: _stressLevel.toInt().toString(),
              onChanged: (value) => setState(() => _stressLevel = value),
            ),
            Text('الضغط: ${_stressLevel.toInt()}/10', textAlign: TextAlign.center),
            const SizedBox(height: 20),
            const Text('اختر إيموجي', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              children: _emojiOptions.map((emoji) => ChoiceChip(
                label: Text(emoji, style: const TextStyle(fontSize: 24)),
                selected: _selectedEmoji == emoji,
                onSelected: (selected) => setState(() => _selectedEmoji = emoji),
              )).toList(),
            ),
            const SizedBox(height: 20),
            const Text('السلوكيات الإيجابية', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            ..._behaviorOptions.map((behavior) => CheckboxListTile(
              title: Text(behavior),
              value: _selectedBehaviors.contains(behavior),
              onChanged: (checked) {
                setState(() {
                  if (checked == true) {
                    _selectedBehaviors.add(behavior);
                  } else {
                    _selectedBehaviors.remove(behavior);
                  }
                });
              },
            )),
            const SizedBox(height: 20),
            TextFormField(
              controller: _notesController,
              decoration: const InputDecoration(labelText: 'ملاحظات إضافية', border: OutlineInputBorder()),
              maxLines: 4,
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _saveDiary,
              style: ElevatedButton.styleFrom(
                backgroundColor: ThemeConfig.primaryColor,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('حفظ اليومية', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }
}
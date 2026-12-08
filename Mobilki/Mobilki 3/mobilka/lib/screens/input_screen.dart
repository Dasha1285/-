import 'package:flutter/material.dart';

import 'result_screen.dart';

/// Первый экран: форма ввода веса и роста + чек-бокс согласия.
/// ВАРИАНТ 1 — калькулятор ИМТ.
class InputScreen extends StatefulWidget {
  const InputScreen({super.key});

  @override
  State<InputScreen> createState() => _InputScreenState();
}

class _InputScreenState extends State<InputScreen> {
  // Ключ формы — нужен для валидации (как в Рисунке 11)
  final _formKey = GlobalKey<FormState>();

  // Контроллеры текстовых полей
  final _weightController = TextEditingController();
  final _heightController = TextEditingController();

  // Согласие на обработку данных (как в Рисунке 15 — CheckboxListTile)
  bool _agreement = false;

  @override
  void dispose() {
    _weightController.dispose();
    _heightController.dispose();
    super.dispose();
  }

  /// Основная функция: проверяет форму и чек-бокс,
  /// затем передаёт данные на второй экран через конструктор (как в Рисунке 17).
  void _calculate() {
    // Сначала проверяем согласие — если не отмечено, показываем ошибку
    if (!_agreement) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Необходимо дать согласие на обработку данных'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Проверяем все поля формы через FormState.validate()
    if (_formKey.currentState!.validate()) {
      // Парсим значения (поддерживаем запятую и точку как десятичный разделитель)
      final weight = double.parse(
        _weightController.text.replaceAll(',', '.'),
      );
      final height = double.parse(
        _heightController.text.replaceAll(',', '.'),
      );

      // Переход на второй экран с передачей параметров через конструктор
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ResultScreen(weight: weight, height: height),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        
        title: const Text('Назарова Дарья Андреевна'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                const SizedBox(height: 8),
                const Text(
                  'Калькулятор ИМТ',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Индекс массы тела (ИМТ) — это показатель, '
                  'позволяющий оценить соотношение массы тела и роста человека.',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),

                // Поле «Вес» — числовая клавиатура (Рисунок 13)
                TextFormField(
                  controller: _weightController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Вес (кг)',
                    hintText: 'Например: 70',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.monitor_weight),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Пожалуйста, введите вес';
                    }
                    final n = double.tryParse(value.replaceAll(',', '.'));
                    if (n == null) {
                      return 'Введите корректное число';
                    }
                    if (n <= 0) {
                      return 'Вес должен быть больше 0';
                    }
                    if (n > 500) {
                      return 'Введите реалистичное значение веса (до 500 кг)';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Поле «Рост» — числовая клавиатура
                TextFormField(
                  controller: _heightController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Рост (см)',
                    hintText: 'Например: 175',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.height),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Пожалуйста, введите рост';
                    }
                    final n = double.tryParse(value.replaceAll(',', '.'));
                    if (n == null) {
                      return 'Введите корректное число';
                    }
                    if (n <= 0) {
                      return 'Рост должен быть больше 0';
                    }
                    if (n > 300) {
                      return 'Введите реалистичное значение роста (до 300 см)';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),

                // Чек-бокс на согласие обработки данных (Рисунок 15)
                CheckboxListTile(
                  value: _agreement,
                  title: const Text(
                    'Я согласен на обработку персональных данных',
                  ),
                  controlAffinity: ListTileControlAffinity.leading,
                  onChanged: (bool? value) {
                    setState(() {
                      _agreement = value!;
                    });
                  },
                ),
                const SizedBox(height: 24),

                // Кнопка «Рассчитать»
                ElevatedButton(
                  onPressed: _calculate,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    textStyle: const TextStyle(fontSize: 18),
                  ),
                  child: const Text('Рассчитать'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

/// Второй экран: получает вес и рост через конструктор,
/// рассчитывает ИМТ и отображает результат с категорией.
class ResultScreen extends StatelessWidget {
  // Данные, переданные с первого экрана (как в Рисунке 17)
  final double weight;
  final double height;

  const ResultScreen({
    super.key,
    required this.weight,
    required this.height,
  });

  /// Расчёт ИМТ: вес (кг) / рост (м)²
  double get _bmi {
    final heightM = height / 100; // перевод см → м
    return weight / (heightM * heightM);
  }

  @override
  Widget build(BuildContext context) {
    final bmi = _bmi;

    // Определяем категорию ИМТ, цвет и рекомендацию
    String category;
    Color categoryColor;
    String recommendation;

    if (bmi < 18.5) {
      category = 'Недостаточный вес';
      categoryColor = Colors.blue;
      recommendation =
          'Рекомендуется проконсультироваться с врачом для коррекции питания.';
    } else if (bmi < 25) {
      category = 'Нормальный вес';
      categoryColor = Colors.green;
      recommendation = 'Ваш вес находится в пределах нормы. Так держать!';
    } else if (bmi < 30) {
      category = 'Избыточный вес';
      categoryColor = Colors.orange;
      recommendation =
          'Рекомендуется увеличить физическую активность и следить за питанием.';
    } else if (bmi < 35) {
      category = 'Ожирение I степени';
      categoryColor = Colors.deepOrange;
      recommendation = 'Рекомендуется обратиться к врачу для коррекции веса.';
    } else if (bmi < 40) {
      category = 'Ожирение II степени';
      categoryColor = Colors.red;
      recommendation = 'Необходима консультация врача и изменение образа жизни.';
    } else {
      category = 'Ожирение III степени';
      categoryColor = Colors.red.shade900;
      recommendation = 'Срочно обратитесь к врачу для медицинского наблюдения.';
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Результат расчёта'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const SizedBox(height: 16),
              const Text(
                'Ваш индекс массы тела',
                style: TextStyle(fontSize: 18, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                bmi.toStringAsFixed(2),
                style: const TextStyle(
                  fontSize: 64,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
                textAlign: TextAlign.center,
              ),
              const Text(
                'кг/м²',
                style: TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),

              // Карточка с категорией и рекомендацией
              Card(
                color: categoryColor.withOpacity(0.15),
                elevation: 2,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: <Widget>[
                      Text(
                        category,
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: categoryColor,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        recommendation,
                        style: const TextStyle(fontSize: 15),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Карточка с исходными данными
              Card(
                elevation: 1,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const Text(
                        'Исходные данные:',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Divider(),
                      _buildDataRow('Вес', '${weight.toStringAsFixed(1)} кг'),
                      _buildDataRow('Рост', '${height.toStringAsFixed(0)} см'),
                      _buildDataRow(
                        'Формула',
                        'ИМТ = вес / (рост в м)²',
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Кнопка возврата на первый экран (Рисунок 18 — Navigator.pop)
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  textStyle: const TextStyle(fontSize: 18),
                ),
                child: const Text('Рассчитать заново'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDataRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Text(label, style: const TextStyle(color: Colors.grey)),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

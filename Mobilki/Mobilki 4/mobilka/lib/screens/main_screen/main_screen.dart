import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubit/main_screen_cubit.dart';
import 'cubit/main_screen_state.dart';

/// Экран калькулятора ИМТ.
/// Содержит BlocBuilder, который перестраивает виджет в зависимости от состояния:
///   - MainScreenInitialState  → форма ввода (вес, рост, чек-бокс)
///   - MainScreenResultState   → карточка с результатом расчёта
///
/// (Соответствует Рисунку 24 — экран с BlocBuilder)
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // Ключ формы — для валидации полей (как в LR3)
  final _formKey = GlobalKey<FormState>();

  // Контроллеры текстовых полей
  final _weightController = TextEditingController();
  final _heightController = TextEditingController();

  // Согласие на обработку данных
  bool _agreement = false;

  @override
  void dispose() {
    _weightController.dispose();
    _heightController.dispose();
    super.dispose();
  }

  /// Обработчик кнопки «Рассчитать»: проверяет чек-бокс и форму,
  /// затем вызывает кубит для расчёта.
  void _onCalculate() {
    // 1. Проверка согласия
    if (!_agreement) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Необходимо дать согласие на обработку данных'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // 2. Проверка полей формы
    if (_formKey.currentState!.validate()) {
      // 3. Парсим значения (поддерживаем запятую и точку)
      final weight =
          double.parse(_weightController.text.replaceAll(',', '.'));
      final height =
          double.parse(_heightController.text.replaceAll(',', '.'));

      // 4. Вызываем кубит — расчёт произойдёт внутри, состояние сменится
      BlocProvider.of<MainScreenCubit>(context).calculate(weight, height);
    }
  }

  /// Обработчик кнопки «Рассчитать заново» — сброс состояния в InitialState
  void _onReset() {
    BlocProvider.of<MainScreenCubit>(context).reset();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // ВАЖНО: замените на своё ФИО
        title: const Text('Назарова Дарья Андреевна'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: BlocBuilder<MainScreenCubit, MainScreenState>(
        builder: (context, state) {
          // В зависимости от состояния показываем разный контент
          if (state is MainScreenResultState) {
            return _buildResultView(state);
          }
          // MainScreenInitialState и любые другие → форма ввода
          return _buildFormView();
        },
      ),
    );
  }

  /// Форма ввода: вес, рост, чек-бокс, кнопка «Рассчитать».
  Widget _buildFormView() {
    return SingleChildScrollView(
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

              // Поле «Вес»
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

              // Поле «Рост»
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

              // Чек-бокс согласия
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
                onPressed: _onCalculate,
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
    );
  }

  /// Карточка с результатом расчёта ИМТ.
  Widget _buildResultView(MainScreenResultState state) {
    return SingleChildScrollView(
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
              state.bmi.toStringAsFixed(2),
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
              color: state.categoryColor.withOpacity(0.15),
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: <Widget>[
                    Text(
                      state.category,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: state.categoryColor,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      state.recommendation,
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
                    _buildDataRow(
                        'Вес', '${state.weight.toStringAsFixed(1)} кг'),
                    _buildDataRow(
                        'Рост', '${state.height.toStringAsFixed(0)} см'),
                    _buildDataRow(
                        'Формула', 'ИМТ = вес / (рост в м)²'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Кнопка «Рассчитать заново» — вызывает cubit.reset()
            ElevatedButton(
              onPressed: _onReset,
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
    );
  }

  /// Вспомогательный виджет — строка «название → значение».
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

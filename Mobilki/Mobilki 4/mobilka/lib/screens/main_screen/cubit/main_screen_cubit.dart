import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'main_screen_state.dart';

/// Кубит калькулятора ИМТ.
/// Содержит бизнес-логику расчёта (формула ИМТ + определение категории).
/// UI только вызывает методы кубита и реагирует на смену состояний.
///
/// (Соответствует Рисункам 22-23 — базовый и готовый классы кубита)
class MainScreenCubit extends Cubit<MainScreenState> {
  // Стартовое состояние — форма ввода
  MainScreenCubit() : super(MainScreenInitialState());

  /// Расчёт ИМТ и эмиссия состояния с результатом.
  /// Формула: ИМТ = вес (кг) / (рост в м)²
  void calculate(double weight, double height) {
    final heightM = height / 100; // перевод см → м
    final bmi = weight / (heightM * heightM);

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
      recommendation =
          'Необходима консультация врача и изменение образа жизни.';
    } else {
      category = 'Ожирение III степени';
      categoryColor = Colors.red.shade900;
      recommendation =
          'Срочно обратитесь к врачу для медицинского наблюдения.';
    }

    emit(MainScreenResultState(
      weight: weight,
      height: height,
      bmi: bmi,
      category: category,
      categoryColor: categoryColor,
      recommendation: recommendation,
    ));
  }

  /// Сброс состояния — возврат к форме ввода.
  void reset() {
    emit(MainScreenInitialState());
  }
}

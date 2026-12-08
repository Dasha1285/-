import 'package:flutter/material.dart';

/// Абстрактный базовый класс состояний экрана калькулятора ИМТ.
/// Все конкретные состояния наследуются от него.
/// (Соответствует Рисунку 21 — абстрактный класс состояний)
abstract class MainScreenState {}

/// Начальное состояние — отображается форма ввода (вес, рост, чек-бокс).
class MainScreenInitialState extends MainScreenState {}

/// Состояние результата — расчёт ИМТ выполнен, показываем результат.
/// Содержит все данные, рассчитанные в кубите.
class MainScreenResultState extends MainScreenState {
  final double weight;
  final double height;
  final double bmi;
  final String category;
  final Color categoryColor;
  final String recommendation;

  MainScreenResultState({
    required this.weight,
    required this.height,
    required this.bmi,
    required this.category,
    required this.categoryColor,
    required this.recommendation,
  });
}

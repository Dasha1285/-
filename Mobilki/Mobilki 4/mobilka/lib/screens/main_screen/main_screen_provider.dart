import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubit/main_screen_cubit.dart';
import 'main_screen.dart';

/// Провайдер кубита — оборачивает экран в BlocProvider,
/// чтобы BlocBuilder внутри MainScreen имел доступ к MainScreenCubit.
///
/// (Соответствует Рисунку 25 — провайдер кубита)
class MainScreenProvider extends StatelessWidget {
  const MainScreenProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<MainScreenCubit>(
      create: (context) => MainScreenCubit(),
      child: const MainScreen(),
    );
  }
}

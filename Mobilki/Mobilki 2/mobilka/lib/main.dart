import 'package:material_ui/material_ui.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Назарова Дарья Андреевна'),
          backgroundColor: const Color.fromARGB(255, 75, 202, 237),
        ),
        body: const MyHomePage(),
      ),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Wrap(
        spacing: 10.0,
        runSpacing: 10.0,
        children: List.generate(6, (index) {
          return Container(
            width: 100,
            height: 100,
            color: Colors.primaries[index % Colors.primaries.length],
          );
        }),
      ),
    );
  }
}
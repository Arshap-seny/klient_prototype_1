import 'package:flutter/material.dart';



///////////////////////////////////функция определения цвета текста////////////////////////////////////////////////////////////////////////////////////////






void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Мое приложение'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 200,
                height: 100,
                color: Colors.white, // Светлый фон
                child: Center(
                  child: Text(
                    'Светлый фон',
                    style: TextStyle(
                      color: chooseTextColor(Colors.white),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Container(
                width: 200,
                height: 100,
                color: const Color.fromARGB(255, 221, 148, 141), // Темный фон
                child: Center(
                  child: Text(
                    'Темный фон',
                    style: TextStyle(
                      color: chooseTextColor(const Color.fromARGB(255, 221, 148, 141)),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Container(
                width: 200,
                height: 100,
                color: Colors.blueGrey, // Средний фон
                child: Center(
                  child: Text(
                    'Средний фон',
                    style: TextStyle(
                      color: chooseTextColor(Colors.blueGrey),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// Функция для выбора цвета текста в зависимости от фона
Color chooseTextColor(Color backgroundColor) {
  // Определите свои цвета для текста
  final Color lightTextColor =
      const Color.fromARGB(255, 255, 248, 143); // Вместо белого
  final Color darkTextColor =
      const Color.fromARGB(255, 74, 78, 80); // Вместо черного

  // Вычислите яркость фона
  final double brightness = backgroundColor.computeLuminance();

  // Выберите цвет текста на основе яркости фона
  // Если фон светлый (больше 0.5), используйте darkTextColor, иначе lightTextColor
  return brightness > 0.3 ? darkTextColor : lightTextColor;
}

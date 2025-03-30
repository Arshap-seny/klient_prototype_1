import 'package:flutter/material.dart';
import 'package:klient_prototype_1/api_service.dart';

class AddWalletScreen extends StatefulWidget {
  const AddWalletScreen({super.key});

  @override
  State<AddWalletScreen> createState() => _AddWalletScreenState();
}

class _AddWalletScreenState extends State<AddWalletScreen> {
  final _formKey = GlobalKey<FormState>();
  final namePercentageController = TextEditingController();
  final sizePercentageRubController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "СОЗДАНИЕ СЧЕТА",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color.fromARGB(255, 151, 154, 219),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: Container(
          padding: EdgeInsets.only(left: 50, right: 50, top: 80, bottom: 180),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(70),
            color: const Color.fromARGB(255, 205, 225, 241),
          ),
          margin: EdgeInsets.only(left: 50, right: 50, top: 50, bottom: 50),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                TextFormField(
                  controller: namePercentageController,
                  decoration: const InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(),
                    hintText: 'Введите имя первой доли',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Пожалуйста, введите текст.';
                    }
                    final RegExp regex = RegExp(r'^[\w\s]+$');
                    if (!regex.hasMatch(value)) {
                      return 'только английские буквы, цифры и пробелы!';
                    }
                    if (value.length > 60) {
                      return 'Текст не должен превышать 60 символов.';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: sizePercentageRubController,
                  decoration: const InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(),
                    hintText: 'Введите размер доли в рублях',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Пожалуйста, введите текст.';
                    }
                    final RegExp regex = RegExp(r'^\d+(?:\.\d+)?$');
                    if (!regex.hasMatch(value)) {
                      return 'только цифры и дробная точка!';
                    }
                    if (value.length > 60) {
                      return 'Текст не должен превышать 60 символов.';
                    }
                    return null;
                  },
                ),
                ElevatedButton(
                  onPressed: () async {
                    final isValid = _formKey.currentState!.validate();
                    if (!isValid) return;
                    final result = await walletCreate(
                        namePercentageController.text,
                        double.parse(sizePercentageRubController.text));
                    if (result == -1) {
                      Navigator.pop(context);
                      showSnackBar(
                        context,
                        'ошибка создания',
                        Colors.redAccent, // Цвет фона
                        Colors.white, // Цвет текста
                      );
                      return;
                    }
                    Navigator.pop(context);
                    showSnackBar(
                      context,
                      'счет создан с id $result',
                      Colors.lightGreenAccent, // Цвет фона
                      Colors.black, // Цвет текста
                    );
                  },
                  child: Text("создать"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void showSnackBar(BuildContext context, String message, Color backgroundColor,
      Color textColor) {
    final snackBar = SnackBar(
      content: Text(
        message,
        style: TextStyle(color: textColor), // Цвет текста
      ),
      backgroundColor: backgroundColor, // Цвет фона
      duration: Duration(seconds: 2), // Время отображения
    );

    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}

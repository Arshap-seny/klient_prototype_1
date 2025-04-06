import 'package:flutter/material.dart';
import 'package:klient_prototype_1/api_service.dart';

class AddPercentageScreen extends StatefulWidget {
  final double walletSize;
  final int idWallet;
  const AddPercentageScreen(
      {super.key, required this.walletSize, required this.idWallet});

  @override
  State<AddPercentageScreen> createState() => _AddPercentageScreenState();
}

class _AddPercentageScreenState extends State<AddPercentageScreen> {
  final _formKey = GlobalKey<FormState>();
  final namePercentageController = TextEditingController();
  final sizePercentageRubController = TextEditingController();
  final sizeWalletRubController = TextEditingController();
  bool _isChecked = false;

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
          padding: EdgeInsets.only(left: 25, right: 25, top: 80, bottom: 180),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(70),
            color: const Color.fromARGB(255, 205, 225, 241),
          ),
          margin: EdgeInsets.only(left: 25, right: 25, top: 25, bottom: 25),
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
                Row(
                  children: [
                    Checkbox(
                      value: _isChecked,
                      onChanged: (value) {
                        setState(() {
                          _isChecked = value ?? false;
                          if (_isChecked == true) {
                            sizeWalletRubController.text =
                                widget.walletSize.toString();
                          }
                        });
                      },
                    ),
                    Text('текущий размер кошелька'),
                  ],
                ),
                TextFormField(
                  controller: sizeWalletRubController,
                  decoration: const InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(),
                    hintText: 'Введите актуальный размер счета',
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
                    _formKey.currentState!.validate();
                    PercentageCreate(
                        widget.idWallet,
                        namePercentageController.text,
                        double.parse(sizePercentageRubController.text),
                        double.parse(sizeWalletRubController.text));
                    Navigator.pop(context);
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

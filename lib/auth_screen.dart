import 'package:flutter/material.dart';
import 'package:klient_prototype_1/api_service.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final _formKey = GlobalKey<FormState>();
  final _dialogFormKey = GlobalKey<FormState>();
  final nameUserController = TextEditingController();
  final passwordController = TextEditingController();
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final login = await storage.read(key: 'login');
    print('$login');
    if (await getWallets() && '$login' == '1') {
      Navigator.pushNamed(context, '/HomeScreen');
    } else {
      storage.write(key: 'login', value: '0');
    }
  }

  @override
  void dispose() {
    passwordController.dispose();
    super.dispose();
  }

  void _showDialogRec() {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (dialogContext, dialogSetState) {
            return AlertDialog(
              title: Text('Введите новый IP'),
              content: SizedBox(
                height: 100,
                child: Column(
                  children: [
                    Form(
                      key: _dialogFormKey,
                      child: TextFormField(
                        controller: _controller,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'заполните поле';
                          }
                          final RegExp regex = RegExp(
                              r'^((25[0-5]|2[0-4]\d|1\d{2}|[1-9]?\d)\.){3}(25[0-5]|2[0-4]\d|1\d{2}|[1-9]?\d)$');
                          if (!regex.hasMatch(value)) {
                            return 'только цифры и дробная точка!';
                          }
                          if (value.length > 60) {
                            return 'Текст не должен превышать 60 символов.';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text('Отмена'),
                ),
                TextButton(
                  onPressed: () async {
                    if (_dialogFormKey.currentState!.validate()) {
                      // Данные валидны и чекбокс выбран
                      final storage = FlutterSecureStorage();
                      // Ждем завершения записи
                      String? ip_adr = _controller.text;
                      await storage.write(
                          key: 'ip', value: "https://$ip_adr:8443/");
                      // Читаем значение после записи

                      // Закрываем экран после всех операций
                      Navigator.of(context).pop();
                    }
                  },
                  child: Text('ОК'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          padding: EdgeInsets.only(left: 25, right: 25, top: 80, bottom: 150),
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
                ElevatedButton(
                  onPressed: () {
                    _showDialogRec();
                  },
                  child: Text("сменить ip"),
                ),
                TextFormField(
                  controller: nameUserController,
                  decoration: const InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(),
                    hintText: 'Введите логин',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Пожалуйста, введите текст.';
                    }
                    final RegExp regex = RegExp(r'^[a-zA-Z0-9]+$');
                    if (!regex.hasMatch(value)) {
                      return 'только английские буквы и цифры!';
                    }
                    if (value.length > 60) {
                      return 'Текст не должен превышать 60 символов.';
                    }
                    return null;
                  },
                ),
                TextFormField(
                  controller: passwordController,
                  decoration: const InputDecoration(
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(),
                    hintText: 'Введите пароль',
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Пожалуйста, введите текст.';
                    }
                    final RegExp regex = RegExp(r'^[a-zA-Z0-9]+$');
                    if (!regex.hasMatch(value)) {
                      return 'только английские буквы и цифры!';
                    }
                    if (value.length > 60) {
                      return 'Текст не должен превышать 60 символов.';
                    }
                    return null;
                  },
                ),
                SizedBox(
                  height: 30,
                ),
                ElevatedButton(
                  onPressed: () async {
                    final isValid = _formKey.currentState!.validate();
                    if (!isValid) return;

                    final result = await authUser(
                        nameUserController.text, passwordController.text);
                    if (result) {
                      Navigator.pushNamed(context, '/HomeScreen');
                      showSnackBar(
                        context,
                        'добро пожаловать',
                        Colors.lightGreenAccent, // Цвет фона
                        Colors.black, // Цвет текста
                      );
                    } else {
                      showSnackBar(
                        context,
                        'неверный логин или пароль',
                        Colors.redAccent, // Цвет фона
                        Colors.white, // Цвет текста
                      );
                    }
                    _formKey.currentState!.save();
                  },
                  child: Text("войти"),
                ),
                ElevatedButton(
                  onPressed: () async {
                    final message = await registerUser(
                        nameUserController.text, passwordController.text);
                    showSnackBar(
                      context,
                      message,
                      const Color.fromARGB(255, 224, 174, 23),
                      Colors.white,
                    );
                    final result = await authUser(
                        nameUserController.text, passwordController.text);
                    if (result) {
                      Navigator.pushNamed(context, '/HomeScreen');
                      showSnackBar(
                        context,
                        'добро пожаловать',
                        Colors.lightGreenAccent,
                        Colors.black,
                      );
                    } else {
                      showSnackBar(
                        context,
                        'ошибка авторизации',
                        Colors.redAccent,
                        Colors.white,
                      );
                    }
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

import 'package:flutter/material.dart';
import 'package:klient_prototype_1/add_wallet_screen.dart';
import 'package:klient_prototype_1/api_service.dart';
import 'package:klient_prototype_1/auth_screen.dart';
import 'package:klient_prototype_1/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    //FuncInit();
    //return Wt1();
    funcInit();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      //home: WalletScreen(),
      home: AuthScreen(),
      routes: {
        '/HomeScreen': (context) => HomeScreen(),
        '/AuthScreen': (context) => AuthScreen(),
        '/AddWalletScreen': (context) => AddWalletScreen(),
        //'/WalletScreen': (context) => WalletScreen(idWallet: '',),
      },
    );
  }
}

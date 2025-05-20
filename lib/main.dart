import 'package:flutter/material.dart';
import 'package:klient_prototype_1/add_wallet_screen.dart';
import 'package:klient_prototype_1/api_service.dart';
import 'package:klient_prototype_1/auth_screen.dart';
import 'package:klient_prototype_1/home_screen.dart';

void main() {
  runApp(const MyApp());
}

final RouteObserver<ModalRoute<void>> routeObserver =
    RouteObserver<ModalRoute<void>>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    //FuncInit();
    funcInit();
    //return Wt1();
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      //home: WalletScreen(),
      home: AuthScreen(),
      navigatorObservers: [routeObserver],
      routes: {
        '/HomeScreen': (context) => HomeScreen(),
        '/AuthScreen': (context) => AuthScreen(),
        '/AddWalletScreen': (context) => AddWalletScreen(),
        //'/WalletScreen': (context) => WalletScreen(idWallet: '',),
      },
    );
  }
}

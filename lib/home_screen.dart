import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:klient_prototype_1/api_service.dart';
import 'package:klient_prototype_1/main.dart';
import 'package:klient_prototype_1/models.dart';
import 'package:klient_prototype_1/wallet_screen.dart';

DateTime _lastCallTime = DateTime.now();

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with RouteAware {
  bool _isLoading = true; // Состояние загрузки
  List<ForWidgetWalletBas> _exportWallets = [];
  List<ForWidgetWalletBas> _exportGlobalOutsidePercentages = [];

  @override
  void initState() {
    super.initState();
    loadData();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)!);
  }

  @override
  void didPopNext() {
    _lastCallTime = DateTime.now();
    loadData(); // Вызов функции для обновления данных
  }

  Future<void> loadData() async {
    setState(() {
      _isLoading = true; // Установить в true до начала загрузки
      _exportWallets = [];
      _exportGlobalOutsidePercentages = [];
    });

    await getWallets();
    setState(() {
      if (globalWallets != null) {
        for (var zn in globalWallets!) {
          _exportWallets.add(
            ForWidgetWalletBas(
              name: zn.id.toString(),
              percentageName: "",
              balanse: zn.size,
              profitMonthRub: zn.profitMonthRub,
              profitMonthPerc: zn.profitMonthPerc,
              profitYearRub: zn.profitYearRub,
              profitYearPerc: zn.profitYearPerc,
              profitAllTimeRub: zn.profitAllTimeRub,
              profitAllTimePerc: zn.profitAllTimePerc,
            ),
          );
        }
      }
      if (globalOutsidePercentages != null) {
        for (var zn in globalOutsidePercentages!) {
          _exportGlobalOutsidePercentages.add(
            ForWidgetWalletBas(
              name: zn.idWallet.toString(),
              percentageName: zn.percentageName,
              balanse: zn.sizePercentage,
              profitMonthRub: zn.profitMonthRub,
              profitMonthPerc: zn.profitMonthPerc,
              profitYearRub: zn.profitYearRub,
              profitYearPerc: zn.profitYearPerc,
              profitAllTimeRub: zn.profitAllTimeRub,
              profitAllTimePerc: zn.profitAllTimePerc,
            ),
          );
        }
      }
      _isLoading = false; // Завершаем загрузку
    });
  }

  @override
  Widget build(BuildContext context) {
    //loadData();
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          "ДОБРО ПОЖАЛОВАТЬ!",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color.fromARGB(255, 151, 154, 219),
        iconTheme: IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            onPressed: () {
              final now = DateTime.now();
              if (now.difference(_lastCallTime) > Duration(seconds: 1)) {
                _lastCallTime = now;
                loadData();
              }
            },
            icon: Icon(Icons.update),
          ),
        ],
      ),
      drawer: Drawer(
        backgroundColor: const Color.fromARGB(255, 215, 208, 255),
        child: Container(
          padding: EdgeInsets.only(top: 80),
          child: Column(
            children: [
              ListTile(
                leading: Transform.scale(
                  scaleX: -1,
                  child: Icon(Icons.logout),
                ),
                title: Text("Выйти"),
                onTap: () {
                  storage.write(key: 'login', value: '0');
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/AuthScreen');
                },
              ),
              ListTile(
                leading: Icon(
                  Icons.delete,
                  color: Colors.red,
                ),
                title: Text(
                  "Удалить",
                  style: TextStyle(
                    color: Colors.red,
                  ),
                ),
                onTap: () {

                },
              )
            ],
          ),
        ),
      ),
      body: Stack(
        children: [
          () {
            if (_isLoading) {
              return const Center(child: CircularProgressIndicator());
            } else {
              return ListView(
                children: [
                  Center(
                    child: Container(
                      margin: const EdgeInsets.only(
                          left: 15, right: 15, top: 10, bottom: 0),
                      child: Row(
                        children: [
                          Expanded(
                            child: Container(
                              height: 1,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            'мои счета',
                            style: TextStyle(
                                fontSize: 16,
                                color: Color.fromARGB(255, 62, 89, 92),
                                fontWeight: FontWeight.w500),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Container(
                              height: 1,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  for (var i = 0; i < _exportWallets.length; i++)
                    WalletBas(
                      importDate: _exportWallets[i],
                      key: Key(_exportWallets[i].name),
                    ),
                  for (var i = 0;
                      i < _exportGlobalOutsidePercentages.length;
                      i++)
                    WalletBas(
                      importDate: _exportGlobalOutsidePercentages[i],
                      key: Key(_exportGlobalOutsidePercentages[i].name),
                    ),
                  Container(
                    height: 200,
                  ),
                ],
              );
            }
          }(),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/AddWalletScreen');
        },
        backgroundColor: Color.fromARGB(255, 151, 154, 219),
        child: Icon(
          Icons.add,
          color: Colors.white,
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
    );
  }
}

class WalletBas extends StatefulWidget {
  final ForWidgetWalletBas importDate; // Принимаем объект Wallet как параметр
  const WalletBas({super.key, required this.importDate});

  @override
  State<WalletBas> createState() => _WalletBasState();
}

class _WalletBasState extends State<WalletBas> {
  int _profitMode = 1;

  String _textNumberWallet = "nil";
  String _textBalanse = "nil";
  String _textPribl = "nil";
  Color _colorRedPribl = const Color.fromARGB(255, 163, 58, 56);
  String _textPercentage = "";

  @override
  void initState() {
    super.initState();
    _updateWalletData(); // Инициализируем данные кошелька при создании виджета
  }

  void _updateWalletData() {
    // Обновляем все текстовые значения и цвет, основываясь на данных Wallet
    _textNumberWallet = '№${widget.importDate.name}';
    _textBalanse = NumberFormat.currency(
      locale: 'ru_RU',
      symbol: '₽',
      decimalDigits: 2,
    ).format(widget.importDate.balanse);

    NumberFormat percentFormat = NumberFormat.percentPattern('ru_RU');
    String formatPAR = NumberFormat.currency(
      locale: 'ru_RU',
      symbol: '₽',
      decimalDigits: 2,
    ).format(widget.importDate.profitAllTimeRub);
    String formatPAP =
        percentFormat.format(widget.importDate.profitAllTimePerc / 100);
    _textPribl = '$formatPAR | $formatPAP за все время';

    _textPercentage = widget.importDate.percentageName;

    // Обработчик цвета
    if (widget.importDate.profitAllTimeRub < 0) {
      _colorRedPribl = const Color.fromARGB(255, 163, 58, 56);
    } else {
      _colorRedPribl = const Color.fromARGB(255, 0, 148, 43);
    }
  }

  void changeProfitMod() {
    _profitMode++;
    if (_profitMode > 3) {
      _profitMode = 1;
    }

    NumberFormat percentFormat = NumberFormat.percentPattern('ru_RU');
    setState(() {
      if (_profitMode == 1) {
        String formatPMR = NumberFormat.currency(
          locale: 'ru_RU',
          symbol: '₽',
          decimalDigits: 2,
        ).format(widget.importDate.profitMonthRub);
        String formatPMP =
            percentFormat.format(widget.importDate.profitMonthPerc / 100);
        _textPribl = '$formatPMR | $formatPMP за месяц';
      }
      if (_profitMode == 2) {
        String formatPYR = NumberFormat.currency(
          locale: 'ru_RU',
          symbol: '₽',
          decimalDigits: 2,
        ).format(widget.importDate.profitYearRub);
        String formatPYP =
            percentFormat.format(widget.importDate.profitYearPerc / 100);
        _textPribl = '$formatPYR | $formatPYP за год';
      }
      if (_profitMode == 3) {
        String formatPAR = NumberFormat.currency(
          locale: 'ru_RU',
          symbol: '₽',
          decimalDigits: 2,
        ).format(widget.importDate.profitAllTimeRub);
        String formatPAP =
            percentFormat.format(widget.importDate.profitAllTimePerc / 100);
        _textPribl = '$formatPAR | $formatPAP за все время';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) =>
                  WalletScreen(idWallet: widget.importDate.name)),
        );
        //WidgetsBinding.instance.addPostFrameCallback((_) {
        //  HomeScreenKey.currentState?.loadData();
        //});
      },
      child: Container(
        margin: const EdgeInsets.only(left: 15, right: 15, top: 10, bottom: 10),
        padding: const EdgeInsets.only(left: 15, top: 5, bottom: 9, right: 15),
        height: 120,
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 190, 238, 255),
          borderRadius: BorderRadius.circular(25),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _textNumberWallet,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w500,
                    color: Color.fromARGB(255, 89, 89, 89),
                  ),
                ),
                Text(
                  _textPercentage,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w500,
                    color: Color.fromARGB(255, 89, 89, 89),
                  ),
                ),
              ],
            ),
            Text(
              _textBalanse,
              style: const TextStyle(
                fontSize: 35,
                fontWeight: FontWeight.w500,
                color: Color.fromARGB(255, 59, 58, 59),
              ),
            ),
            GestureDetector(
              onTap: () {
                changeProfitMod();
              },
              child: Text(
                _textPribl,
                style: TextStyle(
                    fontSize: 16,
                    color: _colorRedPribl,
                    fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

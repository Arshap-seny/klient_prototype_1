import 'package:klient_prototype_1/add_percentage_screen.dart';
import 'package:klient_prototype_1/main.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:klient_prototype_1/api_service.dart';
import 'package:klient_prototype_1/models.dart';

DateTime _lastCallTime = DateTime.now();

List<Color> ColorsPercentage = [
  Color.fromARGB(255, 181, 82, 0),
  Color.fromARGB(255, 255, 147, 0),
  Color.fromARGB(255, 176, 235, 235),
  Color.fromARGB(255, 0, 191, 191),
  Color.fromARGB(255, 0, 120, 119),
  Color.fromARGB(255, 0, 66, 66),
  Color.fromARGB(255, 251, 160, 113),
  Color.fromARGB(255, 255, 176, 146),
  Color.fromARGB(255, 255, 138, 114),
  //--------------
  Color.fromARGB(255, 38, 70, 83),
  Color.fromARGB(255, 40, 114, 113),
  Color.fromARGB(255, 42, 157, 143),
  Color.fromARGB(255, 138, 177, 125),
  Color.fromARGB(255, 186, 187, 116),
  Color.fromARGB(255, 233, 196, 106),
  Color.fromARGB(255, 239, 179, 102),
  Color.fromARGB(255, 244, 162, 97),
  Color.fromARGB(255, 238, 137, 89),
  Color.fromARGB(255, 231, 111, 81),
  //--------------
  Color.fromARGB(255, 121, 125, 98),
  Color.fromARGB(255, 155, 155, 122),
  Color.fromARGB(255, 186, 165, 135),
  Color.fromARGB(255, 217, 174, 148),
  Color.fromARGB(255, 255, 203, 105),
  Color.fromARGB(255, 232, 172, 101),
  Color.fromARGB(255, 208, 140, 96),
  Color.fromARGB(255, 181, 132, 99),
  Color.fromARGB(255, 153, 123, 102),
  //--------------
  Color.fromARGB(255, 208, 0, 0),
  Color.fromARGB(255, 255, 186, 8),
  Color.fromARGB(255, 203, 255, 140),
  Color.fromARGB(255, 143, 227, 136),
  Color.fromARGB(255, 27, 153, 139),
  Color.fromARGB(255, 49, 133, 252),
  Color.fromARGB(255, 93, 46, 140),
  Color.fromARGB(255, 70, 35, 122),
  Color.fromARGB(255, 255, 123, 156),
  Color.fromARGB(255, 255, 155, 133),
];

class WalletScreen extends StatefulWidget {
  String idWallet;
  WalletScreen({super.key, required this.idWallet});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> with RouteAware {
  int _expandedIndex = -1;
  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();
  bool _isLoading = true; // Состояние загрузки
  List<forWidgetWalletBas> _exportWallets = [];
  List<ChartData> data = [];
  bool _isChecked = false;
  forWidgetWalletBas? _exportWalletKonkretik;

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
    print('Я родился!');
    loadData(); // Вызов функции для обновления данных
  }

  void _showDialogRec() {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (dialogContext, dialogSetState) {
            return AlertDialog(
              title: Text('Введите размер счета'),
              content: SizedBox(
                height: 100,
                child: Column(
                  children: [
                    Row(
                      children: [
                        Checkbox(
                          value: _isChecked,
                          onChanged: (value) {
                            dialogSetState(() {
                              _isChecked = value ?? false;
                              if (_isChecked == true) {
                                _controller.text =
                                    _exportWalletKonkretik!.balanse.toString();
                              }
                            });
                          },
                        ),
                        Text('Ввести текущий размер'),
                      ],
                    ),
                    Form(
                      key: _formKey,
                      child: TextFormField(
                        controller: _controller,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'заполните поле';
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
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // Данные валидны и чекбокс выбран
                      walletRecalculation(int.parse(widget.idWallet),
                          double.parse(_controller.text));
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

  Future<void> loadData() async {
    setState(() {
      _isLoading = true;
      _exportWallets = [];
      data = [];
    });

    await getWallet(int.parse(widget.idWallet));
    setState(() {
      if (globalWallet != null) {
        for (var zn in globalWallet!) {
          _exportWallets.add(
            forWidgetWalletBas(
              name: zn.percentageName,
              percentageName: '${zn.sizePercentagePerc}%',
              balanse: zn.sizePercentageRub,
              profitMonthRub: zn.profitMonthRub,
              profitMonthPerc: zn.profitMonthPerc,
              profitYearRub: zn.profitYearRub,
              profitYearPerc: zn.profitYearPerc,
              profitAllTimeRub: zn.profitAllTimeRub,
              profitAllTimePerc: zn.profitAllTimePerc,
            ),
          );
          data.add(
              ChartData(label: zn.percentageName, value: zn.sizePercentageRub));
        }
      }
      if (walletKonkretik != null) {
        _exportWalletKonkretik = forWidgetWalletBas(
            name: walletKonkretik!.id.toString(),
            percentageName: '',
            balanse: walletKonkretik!.size,
            profitMonthRub: walletKonkretik!.profitMonthRub,
            profitMonthPerc: walletKonkretik!.profitMonthPerc,
            profitYearRub: walletKonkretik!.profitYearRub,
            profitYearPerc: walletKonkretik!.profitYearPerc,
            profitAllTimeRub: walletKonkretik!.profitAllTimeRub,
            profitAllTimePerc: walletKonkretik!.profitAllTimePerc);
      }

      _isLoading = false; // Завершаем загрузку
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(
          'СЧЕТ №${widget.idWallet}',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color.fromARGB(255, 208, 140, 96),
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
      body: Stack(
        children: [
          () {
            if (_isLoading) {
              return const Center(child: CircularProgressIndicator());
            } else {
              return ListView(
                children: [
                  Container(
                    margin: EdgeInsets.only(
                        right: 15, left: 15, top: 10, bottom: 6),
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 255, 227, 211),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        IconButton(
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) => AlertDialog(
                                title: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Icon(
                                      Icons.delete,
                                      color: Colors.red,
                                    ),
                                    const Text('Удалить счет?'),
                                  ],
                                ),
                                //content:
                                actions: <Widget>[
                                  TextButton(
                                    onPressed: () {
                                      Navigator.of(context).pop();
                                    },
                                    child: const Text('Отмена'),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      walletDelete(int.parse(widget.idWallet));
                                      Navigator.of(context).pop();
                                      Navigator.pop(context);
                                    },
                                    child: const Text('Да'),
                                  ),
                                ],
                              ),
                            );
                          },
                          icon: Icon(
                            Icons.delete,
                            size: 40,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            _showDialogRec();
                          },
                          icon: Icon(
                            Icons.calculate,
                            size: 40,
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => AddPercentageScreen(
                                        walletSize:
                                            _exportWalletKonkretik!.balanse,
                                        idWallet: int.parse(widget.idWallet),
                                      )),
                            );
                          },
                          icon: Icon(
                            Icons.add,
                            size: 40,
                          ),
                        ),
                      ],
                    ),
                  ),
                  walletBasKonkretik(
                    importDate: _exportWalletKonkretik!,
                    indexList: 0,
                    key: Key(walletKonkretik.toString()),
                  ),
                  Container(
                    margin:
                        EdgeInsets.only(right: 15, left: 15, top: 6, bottom: 6),
                    decoration: BoxDecoration(
                      color: Color.fromARGB(255, 255, 227, 211),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: MyHomePage(data: data), // Передача данных
                  ),
                  for (var i = 0; i < _exportWallets.length; i++)
                    PercentageBas(
                      idWallet: int.parse(widget.idWallet),
                      walletSize: _exportWalletKonkretik!.balanse,
                      index: i,
                      isExpanded: _expandedIndex == i,
                      onTap: () {
                        setState(() {
                          // Обновляем индекс расширенного контейнера
                          print('что-то происходит');
                          _expandedIndex = _expandedIndex == i ? -1 : i;
                        });
                      },
                      importDate: _exportWallets[i],
                      indexList: i,
                      key: Key(_exportWallets[i].name),
                    ),
                ],
              );
            }
          }(),
        ],
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final List<ChartData> data;

  const MyHomePage({super.key, required this.data});

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    final List<ChartData> chartData = generateData(widget.data);

    return LayoutBuilder(
      builder: (context, constraints) {
        return AspectRatio(
          aspectRatio: 8 / 10,
          child: DynamicPieChart(data: chartData),
        );
      },
    );
  }
}

class DynamicPieChart extends StatelessWidget {
  final List<ChartData> data;

  const DynamicPieChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return SfCircularChart(
      series: <CircularSeries>[
        PieSeries<ChartData, String>(
          dataSource: data,
          xValueMapper: (ChartData data, _) => data.label,
          yValueMapper: (ChartData data, _) => data.value,
          pointColorMapper: (ChartData data, _) => data.color,
          dataLabelSettings: DataLabelSettings(isVisible: true),
        )
      ],
      legend: Legend(
        isVisible: true,
        position: LegendPosition.bottom,
        overflowMode: LegendItemOverflowMode.wrap,
      ),
    );
  }
}

class ChartData {
  final String label;
  final double value;
  final Color? color;

  ChartData({required this.label, required this.value, this.color});
}

List<ChartData> generateData(List<ChartData> data) {
  return List.generate(data.length, (index) {
    return ChartData(
        label: data[index].label,
        value: data[index].value,
        color: ColorsPercentage[index % ColorsPercentage.length]);
  });
}

class PercentageBas extends StatefulWidget {
  final int idWallet;
  final forWidgetWalletBas importDate; // Принимаем объект Wallet как параметр
  final double walletSize;
  final int index;
  final bool isExpanded;
  final VoidCallback onTap;
  final int indexList;
  const PercentageBas({
    required this.idWallet,
    required this.walletSize,
    super.key,
    required this.importDate,
    required this.indexList,
    required this.index,
    required this.isExpanded,
    required this.onTap,
  });

  @override
  State<PercentageBas> createState() => _PercentageBasState();
}

class _PercentageBasState extends State<PercentageBas> {
  final _formKey = GlobalKey<FormState>();
  final _formKey2 = GlobalKey<FormState>();
  int _profitMode = 1;
  final _controller = TextEditingController();
  final _controllerPercentageChange = TextEditingController();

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

  void _showDialogdelete() {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (dialogContext, dialogSetState) {
            return AlertDialog(
              title: Text('Введите размер счета'),
              content: SizedBox(
                height: 100,
                child: Column(
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        _controller.text = widget.walletSize.toString();
                      },
                      child: Text('Ввести текущий размер'),
                    ),
                    Form(
                      key: _formKey,
                      child: TextFormField(
                        controller: _controller,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'заполните поле';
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
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      PrecentageDelete(widget.idWallet, widget.importDate.name,
                          double.parse(_controller.text));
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

  void _showDialogPercentageChange() {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (dialogContext, dialogSetState) {
            return AlertDialog(
              title: Text('изменить размер (руб)'),
              content: SizedBox(
                height: 230,
                child: Column(
                  children: [
                    Text('На сколько рублей изменить?'),
                    Form(
                      //-----------------------------------------------------------------------------------------
                      key: _formKey2,
                      child: TextFormField(
                        controller: _controllerPercentageChange,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'заполните поле';
                          }
                          final RegExp regex = RegExp(r'^[+-]?\d+(?:\.\d+)?$');
                          if (!regex.hasMatch(value)) {
                            return 'только цифры и дробная точка!';
                          }
                          if (value.length > 60) {
                            return '60 символов максимум';
                          }
                          return null;
                        },
                      ),
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    ElevatedButton(
                      onPressed: () {
                        _controller.text = widget.walletSize.toString();
                      },
                      child: Text('Ввести текущий размер'),
                    ),
                    Form(
                      key: _formKey,
                      child: TextFormField(
                        controller: _controller,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'заполните поле';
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
                  onPressed: () {
                    if (_formKey.currentState!.validate() &&
                        _formKey2.currentState!.validate()) {
                      PrecentageChange(
                          widget.idWallet,
                          widget.importDate.name,
                          double.parse(_controller.text),
                          double.parse(_controllerPercentageChange.text));
                      //--------------------------------------------------------------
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

  void _updateWalletData() {
    // Обновляем все текстовые значения и цвет, основываясь на данных Wallet
    _textNumberWallet = widget.importDate.name;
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
      _colorRedPribl = chooseTextColor(
          ColorsPercentage[widget.indexList % ColorsPercentage.length], 'red');
    } else {
      _colorRedPribl = chooseTextColor(
          ColorsPercentage[widget.indexList % ColorsPercentage.length],
          'green');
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
      onTap: widget.onTap,
      child: Container(
        margin: const EdgeInsets.only(left: 15, right: 15, top: 6, bottom: 6),
        padding: const EdgeInsets.only(left: 15, top: 5, bottom: 14, right: 15),
        height: widget.isExpanded ? 170 : 120,
        decoration: BoxDecoration(
          color: ColorsPercentage[widget.indexList % ColorsPercentage.length],
          borderRadius: BorderRadius.circular(25),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _textNumberWallet,
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w500,
                        color: chooseTextColor(
                            ColorsPercentage[
                                widget.indexList % ColorsPercentage.length],
                            'wb'),
                      ),
                    ),
                    Text(
                      _textPercentage,
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w500,
                        color: chooseTextColor(
                            ColorsPercentage[
                                widget.indexList % ColorsPercentage.length],
                            'wb'),
                      ),
                    ),
                  ],
                ),
                Text(
                  _textBalanse,
                  style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.w500,
                    color: chooseTextColor(
                        ColorsPercentage[
                            widget.indexList % ColorsPercentage.length],
                        'wb'),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    changeProfitMod();
                    print("прибыль клац");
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
            if (widget.isExpanded)
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      onPressed: () {
                        _showDialogdelete();
                      },
                      icon: Icon(
                        Icons.delete,
                        color: Colors.red,
                        size: 23,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // Код, выполняемый при нажатии
                        _showDialogPercentageChange();
                      },
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.edit,
                            color: Colors.blue,
                            size: 20,
                          ),
                          SizedBox(width: 8),
                          Text(
                            textAlign: TextAlign.center,
                            'изменить',
                            style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                                color: Colors.blue),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class walletBasKonkretik extends StatefulWidget {
  final forWidgetWalletBas importDate;
  final int indexList;
  const walletBasKonkretik(
      {super.key, required this.importDate, required this.indexList});

  @override
  State<walletBasKonkretik> createState() => _walletBasKonkretikState();
}

class _walletBasKonkretikState extends State<walletBasKonkretik> {
  int _profitMode = 1;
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
    _textBalanse = NumberFormat.currency(
      locale: 'ru_RU',
      symbol: '₽',
      decimalDigits: 2,
    ).format(widget.importDate.balanse);
    print(widget.importDate.balanse);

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
      _colorRedPribl = Color.fromARGB(255, 163, 58, 56);
    } else {
      _colorRedPribl = Color.fromARGB(255, 0, 148, 43);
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
    return Container(
      margin: const EdgeInsets.only(left: 15, right: 15, top: 6, bottom: 6),
      padding: const EdgeInsets.only(left: 15, top: 6, bottom: 6, right: 15),
      decoration: BoxDecoration(
        color: Color.fromARGB(255, 213, 237, 245),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Text(
            _textBalanse,
            style: TextStyle(
              fontSize: 35,
              fontWeight: FontWeight.w500,
              color: Color.fromARGB(255, 89, 89, 89),
            ),
          ),
          GestureDetector(
            onTap: () {
              changeProfitMod();
              print("прибыль клац");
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
    );
  }
}

// Функция для выбора цвета текста в зависимости от фона
Color chooseTextColor(Color backgroundColor, String colorOsnova) {
  // Определите свои цвета для текста
  Color lightTextColor =
      const Color.fromARGB(255, 255, 224, 203); // Вместо белого
  Color darkTextColor = const Color.fromARGB(255, 89, 89, 89); // Вместо черного

  if (colorOsnova == 'red') {
    lightTextColor = const Color.fromARGB(255, 255, 135, 131); // Вместо белого
    darkTextColor = Color.fromARGB(255, 163, 58, 56);
  }
  if (colorOsnova == 'green') {
    lightTextColor = const Color.fromARGB(255, 136, 247, 150); // Вместо белого
    darkTextColor = const Color.fromARGB(255, 0, 148, 43); // Вместо черного
  }
  // Вычислите яркость фона
  final double brightness = backgroundColor.computeLuminance();

  // Выберите цвет текста на основе яркости фона
  // Если фон светлый (больше 0.5), используйте darkTextColor, иначе lightTextColor
  return brightness > 0.2 ? darkTextColor : lightTextColor;
}

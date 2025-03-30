/*import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:klient_prototype_1/api_service.dart';
import 'package:klient_prototype_1/models.dart';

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

class Wt1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final List<ChartData> data = [
      ChartData(label: 'Категория 1', value: 30),
      ChartData(label: 'Категория 2', value: 50),
      ChartData(label: 'Категория 3', value: 10),
      ChartData(label: 'Категория 4', value: 10),
      ChartData(label: 'категория 5', value: 25),
      ChartData(label: 'категория 6', value: 32),
      ChartData(label: 'категория 7', value: 17),
      ChartData(label: 'категория 8', value: 4),
      ChartData(label: 'категория 9', value: 5),
    ];

    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.white,
        body: Stack(
          children: [
            ListView(
              children: [
                Container(
                  margin: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Color.fromARGB(255, 255, 227, 211),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: MyHomePage(data: data), // Передача данных
                ),
                // Заголовок 1
                //ListTile(title: Text('Заголовок 1')),
                Center(
                  child: Container(
                    margin: const EdgeInsets.only(
                        left: 15, right: 15, top: 10, bottom: 0),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 1, // Высота линии
                            color: Colors.black, // Цвет линии
                          ),
                        ),
                        const SizedBox(width: 8), // Отступ слева от текста
                        const Text(
                          'мои счета',
                          style: TextStyle(
                              fontSize: 16,
                              color: Color.fromARGB(255, 62, 89, 92),
                              fontWeight: FontWeight.w500),
                        ), // Текст по середине
                        const SizedBox(width: 8), // Отступ справа от текста
                        Expanded(
                          child: Container(
                            height: 1, // Высота линии
                            color: Colors.black, // Цвет линии
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // WalletBas
                ...ColorsPercentage.map(
                    (wallet) => walletBas(importDate: wallet)).toList(),

                // Контейнер
                Container(
                  height: 200, // Высота контейнера
                ),
              ],
            ),
          ],
        ),

        /* ListView(
          children: [
            Container(
              margin: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Color.fromARGB(255, 255, 227, 211),
                borderRadius: BorderRadius.circular(25),
              ),
              child: MyHomePage(data: data), // Передача данных
            ),
            Container(
              color: Colors.amber,
              height: 50,
            ),
            Container(
              color: const Color.fromARGB(255, 7, 255, 61),
              height: 150,
            ),
          ],
        ),*/
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final List<ChartData> data;

  MyHomePage({required this.data});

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

  DynamicPieChart({required this.data});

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

class walletBas extends StatefulWidget {
  final forWidgetWalletBas importDate; // Принимаем объект Wallet как параметр
  const walletBas({Key? key, required this.importDate}) : super(key: key);

  @override
  State<walletBas> createState() => _walletBasState();
}

class _walletBasState extends State<walletBas> {
  int _profitMode = 1;

  String _textProfitMonth = "nil";
  String _textProfitYear = "nil";
  String _textProfitAllTime = "nil";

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
    _textNumberWallet = '№${widget.importDate.numberWallet}';
    _textBalanse = NumberFormat.currency(
      locale: 'ru_RU',
      symbol: '₽',
      decimalDigits: 2,
    ).format(widget.importDate.balanse);

    NumberFormat percentFormat = NumberFormat.percentPattern('ru_RU');

    String formatPMR = NumberFormat.currency(
      locale: 'ru_RU',
      symbol: '₽',
      decimalDigits: 2,
    ).format(widget.importDate.profitMonthRub);
    String formatPMP =
        percentFormat.format(widget.importDate.profitMonthPerc / 100);
    _textProfitMonth = '$formatPMR | $formatPMP за месяц';

    String formatPYR = NumberFormat.currency(
      locale: 'ru_RU',
      symbol: '₽',
      decimalDigits: 2,
    ).format(widget.importDate.profitYearRub);
    String formatPYP =
        percentFormat.format(widget.importDate.profitYearPerc / 100);
    _textProfitYear = '$formatPYR | $formatPYP за год';

    String formatPAR = NumberFormat.currency(
      locale: 'ru_RU',
      symbol: '₽',
      decimalDigits: 2,
    ).format(widget.importDate.profitAllTimeRub);
    String formatPAP =
        percentFormat.format(widget.importDate.profitAllTimePerc / 100);
    _textProfitAllTime = '$formatPAR | $formatPAP за все время';

    _textPribl = _textProfitAllTime; // Устанавливаем значение по умолчанию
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
    return Container(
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
              print("прибыль клац");
            },
            child: Text(
              _textPribl,
              style: TextStyle(
                  fontSize: 16,
                  color: _colorRedPribl,
                  fontWeight: FontWeight.w500),
            ),
          )
        ],
      ),
    );
  }
}*/

class Wallet {
  final int id;
  final double size;
  final double profitMonthRub;
  final double profitMonthPerc;
  final double profitYearRub;
  final double profitYearPerc;
  final double profitAllTimeRub;
  final double profitAllTimePerc;
  Wallet({
    required this.id,
    required this.size,
    required this.profitMonthRub,
    required this.profitMonthPerc,
    required this.profitYearRub,
    required this.profitYearPerc,
    required this.profitAllTimeRub,
    required this.profitAllTimePerc,
  });
  factory Wallet.fromJson(Map<String, dynamic> json) {
    return Wallet(
      id: json['id'],
      size: json['size'] is int
          ? (json['size'] as int).toDouble()
          : json['size'] as double,
      profitMonthRub: json['profitmonthrub'] is int
          ? (json['profitmonthrub'] as int).toDouble()
          : json['profitmonthrub'] as double,
      profitMonthPerc: json['profitmonthperc'] is int
          ? (json['profitmonthperc'] as int).toDouble()
          : json['profitmonthperc'] as double,
      profitYearRub: json['profityearrub'] is int
          ? (json['profityearrub'] as int).toDouble()
          : json['profityearrub'] as double,
      profitYearPerc: json['profityearperc'] is int
          ? (json['profityearperc'] as int).toDouble()
          : json['profityearperc'] as double,
      profitAllTimeRub: json['profitalltimerub'] is int
          ? (json['profitalltimerub'] as int).toDouble()
          : json['profitalltimerub'] as double,
      profitAllTimePerc: json['profitalltimeperc'] is int
          ? (json['profitalltimeperc'] as int).toDouble()
          : json['profitalltimeperc'] as double,
    );
  }
}

class OutsidePercentage {
  final int idWallet;
  final String percentageName;
  final double sizePercentage;
  final double profitMonthRub;
  final double profitMonthPerc;
  final double profitYearRub;
  final double profitYearPerc;
  final double profitAllTimeRub;
  final double profitAllTimePerc;
  OutsidePercentage({
    required this.idWallet,
    required this.percentageName,
    required this.sizePercentage,
    required this.profitMonthRub,
    required this.profitMonthPerc,
    required this.profitYearRub,
    required this.profitYearPerc,
    required this.profitAllTimeRub,
    required this.profitAllTimePerc,
  });
  factory OutsidePercentage.fromJson(Map<String, dynamic> json) {
    return OutsidePercentage(
      idWallet: json['idwallet'],
      percentageName: json['percentagename'],
      sizePercentage: json['sizepercentage'] is int
          ? (json['sizepercentage'] as int).toDouble()
          : json['sizepercentage'] as double,
      profitMonthRub: json['profitmonthrub'] is int
          ? (json['profitmonthrub'] as int).toDouble()
          : json['profitmonthrub'] as double,
      profitMonthPerc: json['profitmonthperc'] is int
          ? (json['profitmonthperc'] as int).toDouble()
          : json['profitmonthperc'] as double,
      profitYearRub: json['profityearrub'] is int
          ? (json['profityearrub'] as int).toDouble()
          : json['profityearrub'] as double,
      profitYearPerc: json['profityearperc'] is int
          ? (json['profityearperc'] as int).toDouble()
          : json['profityearperc'] as double,
      profitAllTimeRub: json['profitalltimerub'] is int
          ? (json['profitalltimerub'] as int).toDouble()
          : json['profitalltimerub'] as double,
      profitAllTimePerc: json['profitalltimeperc'] is int
          ? (json['profitalltimeperc'] as int).toDouble()
          : json['profitalltimeperc'] as double,
    );
  }
}

class Percentageimport {
  final String percentageName;
  final double sizePercentageRub;
  final double sizePercentagePerc;
  final double profitMonthRub;
  final double profitMonthPerc;
  final double profitYearRub;
  final double profitYearPerc;
  final double profitAllTimeRub;
  final double profitAllTimePerc;
  Percentageimport({
    required this.percentageName,
    required this.sizePercentageRub,
    required this.sizePercentagePerc,
    required this.profitMonthRub,
    required this.profitMonthPerc,
    required this.profitYearRub,
    required this.profitYearPerc,
    required this.profitAllTimeRub,
    required this.profitAllTimePerc,
  });
  factory Percentageimport.fromJson(Map<String, dynamic> json) {
    return Percentageimport(
      percentageName: json['percentagename'],
      sizePercentageRub: json['sizepercentagerub'] is int
          ? (json['sizepercentagerub'] as int).toDouble()
          : json['sizepercentagerub'] as double,
      sizePercentagePerc: json['sizepercentageperc'] is int
          ? (json['sizepercentageperc'] as int).toDouble()
          : json['sizepercentageperc'] as double,
      profitMonthRub: json['profitmonthrub'] is int
          ? (json['profitmonthrub'] as int).toDouble()
          : json['profitmonthrub'] as double,
      profitMonthPerc: json['profitmonthperc'] is int
          ? (json['profitmonthperc'] as int).toDouble()
          : json['profitmonthperc'] as double,
      profitYearRub: json['profityearrub'] is int
          ? (json['profityearrub'] as int).toDouble()
          : json['profityearrub'] as double,
      profitYearPerc: json['profityearperc'] is int
          ? (json['profityearperc'] as int).toDouble()
          : json['profityearperc'] as double,
      profitAllTimeRub: json['profitalltimerub'] is int
          ? (json['profitalltimerub'] as int).toDouble()
          : json['profitalltimerub'] as double,
      profitAllTimePerc: json['profitalltimeperc'] is int
          ? (json['profitalltimeperc'] as int).toDouble()
          : json['profitalltimeperc'] as double,
    );
  }
}

class ForWidgetWalletBas {
  final String name;
  final String percentageName;
  final double balanse;
  final double profitMonthRub;
  final double profitMonthPerc;
  final double profitYearRub;
  final double profitYearPerc;
  final double profitAllTimeRub;
  final double profitAllTimePerc;
  ForWidgetWalletBas({
    required this.name,
    required this.percentageName,
    required this.balanse,
    required this.profitMonthRub,
    required this.profitMonthPerc,
    required this.profitYearRub,
    required this.profitYearPerc,
    required this.profitAllTimeRub,
    required this.profitAllTimePerc,
  });
}

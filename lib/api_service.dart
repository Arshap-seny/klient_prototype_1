import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:http/io_client.dart';
import 'dart:convert';
import 'dart:io';
import 'package:crypto/crypto.dart';
import 'package:klient_prototype_1/models.dart';

List<Wallet>? globalWallets;
List<Percentageimport>? globalWallet;
List<OutsidePercentage>? globalOutsidePercentages;
Wallet? walletKonkretik;

var storage = FlutterSecureStorage();
/*ключи хранилища
ssl_pinning_hash - hash
jwt_token - jwt токен
login - 1-вошел 0-невошел
ip - ip
*/
//String serverIp = 'https://localhost:8443/'; //flutter build apk
void funcInit() {
  //15:03:1E:96:F5:56:2B:ED:8B:C7:D2:20:29:6F:B1:05:CF:81:B6:56:1E:E8:AA:CE:11:69:84:9D:82:8B:1B:EF
  storage.write(
      key: 'ssl_pinning_hash',
      value:
          '15:03:1E:96:F5:56:2B:ED:8B:C7:D2:20:29:6F:B1:05:CF:81:B6:56:1E:E8:AA:CE:11:69:84:9D:82:8B:1B:EF');
  storage.write(key: 'login', value: '0');
}

//создание безопасного клиента, который сравнивает хэши сертификатов
Future<HttpClient> _createSecureHttpClient() async {
  //получаем из хранилища хэш
  final storedHash = await storage.read(key: 'ssl_pinning_hash');
  print(storedHash);
  if (storedHash == null) {
    throw Exception('Хеш сертификата не найден');
  }
  //создаем http клиента
  final httpClient = HttpClient()
    //устанавливаем обработчик, который вызывается,
    //когда сертификат сервера не соответствует ожидаемому.
    //в нем преобразуем и сравниваем хэши
    ..badCertificateCallback = (cert, host, port) {
      final certBytes = cert.der;
      final certHash = sha256.convert(certBytes).bytes;
      final actualHash =
          certHash.map((e) => e.toRadixString(16).padLeft(2, '0')).join(':');
      return actualHash.toLowerCase() == storedHash.toLowerCase();
    };
  //возвращаем безопасный клиент с настроенным SSL-пиннингом
  return httpClient;
}

//запрос на авторизацию пользователя(получение токена для идентификации)
Future<bool> authUser(String username, String password) async {
  final serverIp = await storage.read(key: 'ip');
  final url = Uri.parse('${serverIp}users/authorization');
  final httpClient = await _createSecureHttpClient();
  final client = IOClient(httpClient);
  //отправляем post запрос и получаем ответ
  final response = await client.post(
    url,
    headers: {
      'Content-Type': 'application/json',
    },
    body: jsonEncode({'username': username, 'password': password}),
  );
  //если успех (код 200) декодируем json и сохраняем токен в безопасное хранилище
  if (response.statusCode == 200) {
    final token = jsonDecode(response.body)['token'];
    await storage.write(key: 'jwt_token', value: token);
    await storage.write(key: 'login', value: '1');
    return true;
  } else {
    final err = response.body;
    print('ошибка: $err');
    return false;
  }
}

//запрос на создание пользователя
Future<String> registerUser(String username, String password) async {
  final serverIp = await storage.read(key: 'ip');
  final url = Uri.parse('${serverIp}users/create');
  final httpClient = await _createSecureHttpClient();
  final client = IOClient(httpClient);
  final response = await client.post(
    url,
    headers: {
      'Content-Type': 'application/json',
    },
    body: jsonEncode({'username': username, 'password': password}),
  );
  if (response.statusCode == 201) {
    print('пользователь создан');
    return 'пользователь создан';
  } else if (jsonDecode(response.body)['errcode'] == 1) {
    return 'пользователь с таким именем уже существует';
  } else {
    final err = response.body;
    print('ошибка: $err');
    return 'Ошибка при создании пользователя';
  }
}

//запрос на получения информации всех счетов
Future<bool> getWallets() async {
  globalWallets = [];
  globalOutsidePercentages = [];
  final serverIp = await storage.read(key: 'ip');
  final url = Uri.parse('${serverIp}wallets');
  final httpClient = await _createSecureHttpClient();
  final client = IOClient(httpClient);
  final jwtauth = await storage.read(key: 'jwt_token');
  final response = await client.get(
    url,
    headers: {
      'Authorization': '$jwtauth',
    },
  );

  if (response.statusCode != 200) {
    print('Ошибка при получении данных');
    final err = response.body;
    print('ошибка: $err');
    return false;
  }

  final jsonData = jsonDecode(response.body);
  if (jsonData != null && jsonData['wallet'] != null) {
    globalWallets = jsonData['wallet']
        .map<Wallet>((json) => Wallet.fromJson(json))
        .toList();
  } else {
    globalWallets = [];
  }
  if (jsonData != null && jsonData['outsidepercentage'] != null) {
    globalOutsidePercentages = jsonData['outsidepercentage']
        .map<OutsidePercentage>((json) => OutsidePercentage.fromJson(json))
        .toList();
  } else {
    globalOutsidePercentages = [];
  }

  print('данные получены');
  return true;
  //walletBasKey.currentState?.//и метод который хотим вызвать
}

Future<bool> getWallet(int idWallet) async {
  globalWallet = [];
  final serverIp = await storage.read(key: 'ip');
  final url = Uri.parse('${serverIp}wallet');
  final httpClient = await _createSecureHttpClient();
  final client = IOClient(httpClient);
  final jwtauth = await storage.read(key: 'jwt_token');
  final response = await client.post(
    url,
    headers: {
      'Authorization': '$jwtauth',
    },
    body: jsonEncode({
      'idwallet': idWallet,
    }),
  );
  if (response.statusCode != 200) {
    print('Ошибка при получении данных');
    final err = response.body;
    print('ошибка: $err');
    return false;
  }
  final jsonData = jsonDecode(response.body);
  if (jsonData != null && jsonData['precentage'] != null) {
    globalWallet = jsonData['precentage']
        .map<Percentageimport>((json) => Percentageimport.fromJson(json))
        .toList();
  } else {
    globalWallet = [];
  }
  if (jsonData != null && jsonData['wallet'] != null) {
    walletKonkretik = Wallet.fromJson(jsonData['wallet']);
  }

  print('данные получены');
  return true;
}

Future<int> walletCreate(String name, double size) async {
  final serverIp = await storage.read(key: 'ip');
  final url = Uri.parse('${serverIp}wallet/create');
  final httpClient = await _createSecureHttpClient();
  final client = IOClient(httpClient);
  final jwtauth = await storage.read(key: 'jwt_token');
  final response = await client.post(
    url,
    headers: {
      'Authorization': '$jwtauth',
    },
    body: jsonEncode({'namepercentage': name, 'sizerub': size}),
  );

  if (response.statusCode == 200) {
    final int idWallet = jsonDecode(response.body)['idwallet'];
    print('данные получены 1');
    return idWallet;
  } else {
    final err = response.body;
    print('ошибка: $err');
    return -1;
  }
}

Future<void> walletRecalculation(int id, double size) async {
  final serverIp = await storage.read(key: 'ip');
  final url = Uri.parse('${serverIp}wallet/recalculation');
  final httpClient = await _createSecureHttpClient();
  final client = IOClient(httpClient);
  final jwtauth = await storage.read(key: 'jwt_token');
  final response = await client.put(
    url,
    headers: {
      'Authorization': '$jwtauth',
    },
    body: jsonEncode({'idwallet': id, 'newsizewalletrub': size}),
  );

  if (response.statusCode == 200) {
    print('пересчет осуществлен');
  } else {
    final err = response.body;
    print('ошибка: $err');
  }
}

Future<void> walletDelete(int walletId) async {
  final serverIp = await storage.read(key: 'ip');
  final url = Uri.parse('${serverIp}wallet');
  final httpClient = await _createSecureHttpClient();
  final client = IOClient(httpClient);
  final jwtauth = await storage.read(key: 'jwt_token');
  await client.delete(
    url,
    headers: {
      'Authorization': '$jwtauth',
    },
    body: jsonEncode({'idwallet': walletId}),
  );
}

Future<void> PrecentageDelete(
    int walletId, String name, double newsizewalletrub) async {
  final serverIp = await storage.read(key: 'ip');
  final url = Uri.parse('${serverIp}wallet/percentage');
  final httpClient = await _createSecureHttpClient();
  final client = IOClient(httpClient);
  final jwtauth = await storage.read(key: 'jwt_token');
  await client.delete(
    url,
    headers: {
      'Authorization': '$jwtauth',
    },
    body: jsonEncode({
      'idwallet': walletId,
      'namepercentage': name,
      'newsizewalletrub': newsizewalletrub
    }),
  );
}

Future<void> PrecentageChange(
    int walletId, String name, double newsizewalletrub, double change) async {
  final serverIp = await storage.read(key: 'ip');
  final url = Uri.parse('${serverIp}wallet/percentage/change');
  final httpClient = await _createSecureHttpClient();
  final client = IOClient(httpClient);
  final jwtauth = await storage.read(key: 'jwt_token');
  await client.put(
    url,
    headers: {
      'Authorization': '$jwtauth',
    },
    body: jsonEncode({
      'idwallet': walletId,
      'namepercentage': name,
      'changepercentagerub': change,
      'newsizewalletrub': newsizewalletrub
    }),
  );
}

Future<void> PercentageCreate(int idWallet, String namePercentage,
    double sizeRub, double newSizeWalletRub) async {
  final serverIp = await storage.read(key: 'ip');
  final url = Uri.parse('${serverIp}wallet/percentage/create');
  final httpClient = await _createSecureHttpClient();
  final client = IOClient(httpClient);
  final jwtauth = await storage.read(key: 'jwt_token');
  final response = await client.post(
    url,
    headers: {
      'Authorization': '$jwtauth',
    },
    body: jsonEncode({
      'idwallet': idWallet,
      'namepercentage': namePercentage,
      'sizerub': sizeRub,
      'newsizewalletrub': newSizeWalletRub
    }),
  );
  if (response.statusCode == 200) {
    print('доля создана успешно');
  } else {
    final err = response.body;
    print('ошибка создания: $err');
  }
}

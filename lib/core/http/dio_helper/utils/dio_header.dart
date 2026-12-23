import 'package:injectable/injectable.dart';

@lazySingleton
class DioHeader {
  Map<String, String> call() {
    return {'Accept': 'application/json', 'Accept-Language': 'en'};
  }
}

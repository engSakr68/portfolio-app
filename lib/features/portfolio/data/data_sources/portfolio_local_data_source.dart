import 'package:portfolio/core/http/models/result.dart';

abstract class PortfolioLocalDataSource {
  Future<MyResult<Map<String, dynamic>>> getPortfolio();

  Future<void> savePortfolio(String body);
}

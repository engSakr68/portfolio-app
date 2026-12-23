import 'package:portfolio/core/http/models/result.dart';

abstract class PortfolioRemoteDataSource {
  Future<MyResult<Map<String, dynamic>>> getPortfolio();
}

import 'package:portfolio/core/http/models/result.dart';
import 'package:portfolio/features/portfolio/data/models/portfolio_model/portfolio_model.dart';

abstract class PortfolioRepository {
  Future<MyResult<Portfolio>> getPortfolio(bool fromRemote);
}

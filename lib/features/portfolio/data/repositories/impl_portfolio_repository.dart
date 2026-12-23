import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:portfolio/core/constants/app_constants.dart';
import 'package:portfolio/core/errors/custom_error.dart';
import 'package:portfolio/core/helpers/di.dart';
import 'package:portfolio/core/helpers/shared_pref_service.dart';
import 'package:portfolio/core/http/models/result.dart';
import 'package:portfolio/features/portfolio/data/data_sources/portfolio_local_data_source.dart';
import 'package:portfolio/features/portfolio/data/data_sources/portfolio_remote_data_source.dart';
import 'package:portfolio/features/portfolio/data/models/portfolio_model/portfolio_model.dart';
import 'package:portfolio/features/portfolio/domain/repositories/portfolio_repository.dart';

@Injectable(as: PortfolioRepository)
class ImplPortfolioRepository extends PortfolioRepository {
  @override
  Future<MyResult<Portfolio>> getPortfolio(bool fromRemote) async {
    if (!fromRemote) {
      final local = getIt<PortfolioLocalDataSource>();
      final parsed = _read(await local.getPortfolio());
      if (parsed.isSuccess) {
        return parsed;
      }

      await getIt<SharedPrefService>().removeString(
        ApplicationConstants.keyPortfolio,
      );
      return _read(await local.getPortfolio());
    }

    final remote = await getIt<PortfolioRemoteDataSource>().getPortfolio();
    if (remote.isError) {
      return MyResult.isError(remote.error!);
    }

    final parsed = _read(remote);
    if (parsed.isSuccess && parsed.data != null) {
      await getIt<PortfolioLocalDataSource>().savePortfolio(
        jsonEncode(remote.data),
      );
    }
    return parsed;
  }

  MyResult<Portfolio> _read(MyResult<Map<String, dynamic>> source) {
    if (source.isError || source.data == null) {
      return MyResult.isError(source.error ?? CustomError(msg: 'Unreadable'));
    }

    try {
      return MyResult.isSuccess(Portfolio.fromJson(source.data!));
    } on Object catch (error) {
      return MyResult.isError(CustomError(msg: error.toString()));
    }
  }
}

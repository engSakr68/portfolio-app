import 'package:portfolio/core/helpers/di.dart';
import 'package:portfolio/core/http/models/result.dart';
import 'package:portfolio/core/requester/requester.dart';
import 'package:portfolio/features/portfolio/data/models/portfolio_model/portfolio_model.dart';
import 'package:portfolio/features/portfolio/domain/repositories/portfolio_repository.dart';

class PortfolioRequester extends Requester<Portfolio> {
  /// Show the saved copy at once, then replace it with the latest.
  Future<void> start() async {
    await request(fromRemote: false);
    await request();
  }

  /// Returns whether the website answered. The current content stays if it didn't.
  Future<bool> refresh() async {
    final result = await getIt.get<PortfolioRepository>().getPortfolio(true);
    return result.when(
      isSuccess: (data) {
        if (data != null) {
          successState(data);
          return true;
        }
        return false;
      },
      isError: (error) {
        if (hasData) {
          successState(data!);
        } else {
          failedState(error, () => request());
        }
        return false;
      },
    );
  }

  @override
  Future<void> request({bool fromRemote = true}) async {
    if (hasNoData) {
      loadingState();
    }

    final result = await getIt.get<PortfolioRepository>().getPortfolio(
      fromRemote,
    );
    result.when(
      isSuccess: (data) {
        if (data != null) {
          successState(data);
        } else if (hasNoData) {
          failedState(result.error!, () => request(fromRemote: fromRemote));
        }
      },
      isError: (error) {
        if (hasData) {
          successState(data!);
        } else {
          failedState(error, () => request(fromRemote: fromRemote));
        }
      },
    );
  }
}

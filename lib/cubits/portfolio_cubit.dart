import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/portfolio.dart';
import '../data/portfolio_repository.dart';

/// Holds the portfolio on screen. The state is null until the saved copy loads.
class PortfolioCubit extends Cubit<Portfolio?> {
  PortfolioCubit(this._repository) : super(null);

  final PortfolioRepository _repository;

  /// Show the saved copy at once, then replace it with the latest.
  Future<void> start() async {
    emit(await _repository.loadSaved());
    await refresh();
  }

  /// Returns whether the website answered. The current content stays if it didn't.
  Future<bool> refresh() async {
    try {
      final latest = await _repository.refresh();

      if (!isClosed) {
        emit(latest);
      }

      return true;
    } on PortfolioUnavailable {
      return false;
    }
  }
}

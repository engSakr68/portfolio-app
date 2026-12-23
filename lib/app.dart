import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'cubits/portfolio_cubit.dart';
import 'cubits/theme_cubit.dart';
import 'data/portfolio.dart';
import 'data/portfolio_repository.dart';
import 'pages/shell_page.dart';
import 'theme/app_theme.dart';

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({
    required this.repository,
    required this.preferences,
    super.key,
  });

  final PortfolioRepository repository;
  final SharedPreferences preferences;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => PortfolioCubit(repository)..start()),
        BlocProvider(create: (_) => ThemeCubit(preferences)),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) => MaterialApp(
          title: 'Mohamed Saber',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: themeMode,
          home: BlocBuilder<PortfolioCubit, Portfolio?>(
            builder: (context, portfolio) => portfolio == null
                ? const Scaffold()
                : ShellPage(portfolio: portfolio),
          ),
        ),
      ),
    );
  }
}

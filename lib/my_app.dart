import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:portfolio/core/bloc/device_cubit/device_cubit.dart';
import 'package:portfolio/core/helpers/di.dart';
import 'package:portfolio/core/routes/router_imports.dart';
import 'package:portfolio/core/theme/themes/app_dark_theme.dart';
import 'package:portfolio/core/theme/themes/app_light_theme.dart';
import 'package:portfolio/features/app_update/domain/requesters/app_update_requester.dart';
import 'package:portfolio/features/portfolio/domain/requesters/portfolio_requester.dart';

class MyApp extends StatelessWidget {
  const MyApp({this.initialTheme = AdaptiveThemeMode.system, super.key});

  final AdaptiveThemeMode initialTheme;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => DeviceCubit()..updateThemeMode(initialTheme),
        ),
        BlocProvider(create: (_) => PortfolioRequester()..start()),
        BlocProvider(create: (_) => AppUpdateRequester()..request()),
      ],
      child: AdaptiveTheme(
        light: AppLightTheme().theme,
        dark: AppDarkTheme().theme,
        initial: initialTheme,
        builder: (theme, darkTheme) {
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            title: 'Mohamed Saber',
            theme: theme,
            darkTheme: darkTheme,
            supportedLocales: const [Locale('en')],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            routerConfig: getIt<AppRouter>().config(),
            builder: EasyLoading.init(
              builder: (ctx, child) {
                ScreenUtil.init(
                  ctx,
                  designSize: const Size(375, 812),
                  minTextAdapt: true,
                );
                return child ?? const SizedBox.shrink();
              },
            ),
          );
        },
      ),
    );
  }
}

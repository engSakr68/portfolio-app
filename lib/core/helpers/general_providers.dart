import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:portfolio/core/bloc/device_cubit/device_cubit.dart';
import 'package:portfolio/features/portfolio/domain/requesters/portfolio_requester.dart';

class GeneralProviders {
  GeneralProviders._();

  static GeneralProviders instance = GeneralProviders._();

  List<BlocProvider> providers(BuildContext context) => [
    BlocProvider<DeviceCubit>(create: (context) => DeviceCubit()),
    BlocProvider<PortfolioRequester>(
      create: (context) => PortfolioRequester()..start(),
    ),
  ];
}

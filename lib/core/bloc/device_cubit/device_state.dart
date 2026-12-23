part of 'device_cubit.dart';

@immutable
abstract class DeviceState {
  const DeviceState(this.model);

  final DeviceModel model;
}

class DeviceInitial extends DeviceState {
  DeviceInitial()
    : super(
        DeviceModel(
          auth: false,
          isTablet: false,
          isBundle: false,
          isSmallPhone: false,
          isNetworkConnected: true,
          locale: const Locale('en'),
          themeMode: AdaptiveThemeMode.system,
        ),
      );
}

class DeviceUpdateState extends DeviceState {
  const DeviceUpdateState(super.model);
}

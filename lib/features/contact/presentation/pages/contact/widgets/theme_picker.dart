part of 'contact_widgets_imports.dart';

class ThemePicker extends StatelessWidget {
  const ThemePicker({required this.controller, super.key});

  final ContactController controller;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return SegmentedButton<ThemeMode>(
      showSelectedIcon: false,
      style: SegmentedButton.styleFrom(
        backgroundColor: colors.surface,
        foregroundColor: colors.muted,
        selectedBackgroundColor: colors.accentSoft,
        selectedForegroundColor: colors.accentText,
        side: BorderSide(color: colors.line),
        minimumSize: const Size(0, 48),
      ),
      segments: const [
        ButtonSegment(value: ThemeMode.system, label: Text('Automatic')),
        ButtonSegment(value: ThemeMode.light, label: Text('Light')),
        ButtonSegment(value: ThemeMode.dark, label: Text('Dark')),
      ],
      selected: {
        controller.themeMode(
          context.watch<DeviceCubit>().state.model.themeMode,
        ),
      },
      onSelectionChanged: (selection) =>
          controller.useTheme(context, selection.first),
    );
  }
}

part of 'contact_widgets_imports.dart';

class ContactRow extends StatelessWidget {
  const ContactRow({
    required this.icon,
    required this.color,
    required this.label,
    required this.link,
    required this.controller,
    this.iconColor = Colors.white,
    this.detail,
    super.key,
  });

  final Widget icon;
  final Color color;
  final Color iconColor;
  final String label;
  final String? detail;
  final String link;
  final ContactController controller;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return ListTile(
      onTap: () => controller.open(context, link),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 4),
      leading: Container(
        width: 42,
        height: 42,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(13),
        ),
        child: IconTheme(
          data: IconThemeData(color: iconColor, size: 21),
          child: icon,
        ),
      ),
      title: Text(label, style: text.titleMedium),
      subtitle: detail == null ? null : Text(detail!, style: text.bodyMedium),
      trailing: Icon(
        Icons.arrow_outward_rounded,
        size: 18,
        color: context.colors.subtle,
      ),
    );
  }
}

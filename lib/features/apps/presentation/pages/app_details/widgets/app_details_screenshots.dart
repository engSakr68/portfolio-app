part of 'app_details_widgets_imports.dart';

class AppDetailsScreenshots extends StatelessWidget {
  const AppDetailsScreenshots(this.app, {super.key});

  final AppProject app;

  @override
  Widget build(BuildContext context) {
    final height = app.hasTabletScreenshots ? 230.0 : 400.0;
    final width = height * (app.hasTabletScreenshots ? 480 / 360 : 270 / 600);

    return SizedBox(
      height: height,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: app.screenshotUrls.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, index) => Semantics(
          image: true,
          label: '${app.name} screen ${index + 1}',
          child: Container(
            width: width,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: context.colors.surfaceMuted,
              borderRadius: BorderRadius.circular(18),
            ),
            foregroundDecoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: context.colors.line),
            ),
            child: CachedNetworkImage(
              imageUrl: app.screenshotUrls[index],
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
              errorWidget: (_, _, _) => Icon(
                Icons.image_not_supported_outlined,
                color: context.colors.subtle,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

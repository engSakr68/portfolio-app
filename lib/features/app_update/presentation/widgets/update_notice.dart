import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:portfolio/core/constants/app_config.dart';
import 'package:portfolio/core/helpers/open_link.dart';
import 'package:portfolio/core/requester/state/requester_state.dart';
import 'package:portfolio/core/theme/colors/app_colors.dart';
import 'package:portfolio/core/widgets/page_list.dart';
import 'package:portfolio/features/app_update/domain/models/app_update.dart';
import 'package:portfolio/features/app_update/domain/requesters/app_update_requester.dart';

/// Says that a newer version is out, above the bottom navigation bar.
class UpdateNotice extends StatelessWidget {
  const UpdateNotice({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppUpdateRequester, RequesterState<AppUpdate>>(
      builder: (context, state) {
        final update = context.read<AppUpdateRequester>().data;
        if (update == null) {
          return const SizedBox.shrink();
        }

        final colors = context.colors;
        final text = Theme.of(context).textTheme;

        return Semantics(
          container: true,
          liveRegion: true,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: colors.surface,
              border: Border(
                top: BorderSide(color: colors.line),
                bottom: BorderSide(color: colors.line),
              ),
            ),
            child: SafeArea(
              top: false,
              bottom: false,
              child: Center(
                heightFactor: 1,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    maxWidth: PageList.maxWidth,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 12, 8, 12),
                    child: Row(
                      spacing: 4,
                      children: [
                        Expanded(
                          child: Wrap(
                            alignment: WrapAlignment.spaceBetween,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 12,
                            runSpacing: 10,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    'Version ${update.version} is out',
                                    style: text.titleMedium,
                                  ),
                                  Text(
                                    'You have ${update.installedVersion}',
                                    style: text.labelMedium,
                                  ),
                                ],
                              ),
                              FilledButton(
                                onPressed: () => openLink(
                                  context,
                                  AppConfig.androidDownloadUrl,
                                ),
                                child: const Text('Download'),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: context.read<AppUpdateRequester>().dismiss,
                          tooltip: 'Dismiss',
                          color: colors.muted,
                          icon: const Icon(Icons.close_rounded),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

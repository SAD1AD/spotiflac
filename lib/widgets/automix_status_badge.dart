import 'package:flutter/material.dart';
import 'package:spotiflac/l10n/l10n.dart';
import 'package:spotiflac/services/automix_status.dart';

class AutoMixStatusBadge extends StatelessWidget {
  const AutoMixStatusBadge({super.key});

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<AutoMixStatus>(
    valueListenable: autoMixStatus,
    builder: (context, status, _) {
      if (status == AutoMixStatus.idle) return const SizedBox.shrink();
      return ValueListenableBuilder<String?>(valueListenable: autoMixStatusDetail, builder: (context, detail, _) {
        return Semantics(
        liveRegion: true,
        child: Padding(
          padding: const EdgeInsets.only(top: 2),
          child:detail != null && detail.isNotEmpty ? Row(mainAxisSize: MainAxisSize.min, children: [Icon(Icons.graphic_eq, size: 13, color: Theme.of(context).colorScheme.primary), const SizedBox(width: 4), Flexible(child: Text(detail, maxLines: 1, overflow: TextOverflow.ellipsis, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Theme.of(context).colorScheme.primary)))]) :  Text(
            status == AutoMixStatus.mixing
                ? context.l10n.autoMixMixing
                : context.l10n.autoMixCrossfading,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
      );
   });
    },
  );
}

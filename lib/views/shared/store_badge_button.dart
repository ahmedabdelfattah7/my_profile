import 'package:ahmed_abdelfattah/core/constants/app_assets.dart';
import 'package:ahmed_abdelfattah/core/theme/app_motion.dart';
import 'package:ahmed_abdelfattah/core/theme/app_text_styles.dart';
import 'package:ahmed_abdelfattah/utils/url_launcher_helper.dart';
import 'package:ahmed_abdelfattah/views/shared/hoverable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum StoreType {
  appStore(
    caption: 'Download on the',
    store: 'App Store',
    logo: AppAssets.appleLogo,
  ),
  playStore(
    caption: 'GET IT ON',
    store: 'Google Play',
    logo: AppAssets.playStoreLogo,
  );

  const StoreType({
    required this.caption,
    required this.store,
    required this.logo,
  });

  final String caption;
  final String store;
  final String logo;
}

/// Official-style store badge. Black in both themes, as the stores require.
class StoreBadgeButton extends StatelessWidget {
  const StoreBadgeButton({
    required this.storeType,
    required this.url,
    required this.appName,
    super.key,
  });

  final StoreType storeType;
  final String url;
  final String appName;

  @override
  Widget build(BuildContext context) {
    const white = TextStyle(color: Colors.white, height: 1);

    final badge = Padding(
      padding: const EdgeInsets.fromLTRB(12, 6, 16, 6),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          SvgPicture.asset(
            storeType.logo,
            height: 22,
            width: 22,
            excludeFromSemantics: true,
          ),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                storeType.caption,
                style: AppTextStyles.sans(
                  weight: FontWeight.w500,
                ).merge(white.copyWith(fontSize: 10)),
              ),
              const SizedBox(height: 2),
              Text(
                storeType.store,
                style: AppTextStyles.sans(
                  weight: FontWeight.w600,
                ).merge(white.copyWith(fontSize: 16)),
              ),
            ],
          ),
        ],
      ),
    );

    return Semantics(
      link: true,
      label: 'Open $appName on ${storeType.store}',
      excludeSemantics: true,
      child: Tooltip(
        message: '$appName on ${storeType.store}',
        child: Hoverable(
          child: badge,
          builder: (context, hovered, child) => Material(
            color: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
              side: BorderSide(
                color: Colors.white.withValues(alpha: hovered ? 0.4 : 0.16),
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => UrlLauncherHelper.openUrl(url),
              splashColor: Colors.white24,
              hoverColor: Colors.white10,
              child: AnimatedOpacity(
                opacity: hovered ? 1 : 0.94,
                duration: AppMotion.fast,
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

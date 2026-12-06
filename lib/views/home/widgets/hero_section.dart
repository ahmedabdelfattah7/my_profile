import 'package:ahmed_abdelfattah/core/constants/app_assets.dart';
import 'package:ahmed_abdelfattah/core/constants/app_strings.dart';
import 'package:ahmed_abdelfattah/core/theme/app_colors.dart';
import 'package:ahmed_abdelfattah/core/theme/app_motion.dart';
import 'package:ahmed_abdelfattah/models/portfolio_section.dart';
import 'package:ahmed_abdelfattah/utils/responsive_helper.dart';
import 'package:ahmed_abdelfattah/utils/url_launcher_helper.dart';
import 'package:ahmed_abdelfattah/views/shared/doodles.dart';
import 'package:ahmed_abdelfattah/views/shared/hoverable.dart';
import 'package:ahmed_abdelfattah/views/shared/reveal.dart';
import 'package:flutter/material.dart';

/// The first screen: greeting, intro and actions beside a tilted photo.
class HeroSection extends StatelessWidget {
  const HeroSection({
    required this.minHeight,
    required this.onNavigate,
    super.key,
  });

  /// Visible height below the navigation bar, so the first screen is
  /// composed as a whole.
  final double minHeight;
  final ValueChanged<PortfolioSection> onNavigate;

  /// Below this width the photo moves under the text.
  static const double _splitMinWidth = 880;

  @override
  Widget build(BuildContext context) {
    final intro = Reveal(
      child: _Intro(
        onSeeWork: () => onNavigate(PortfolioSection.projects),
      ),
    );
    const photo = Reveal(
      delay: Duration(milliseconds: 150),
      duration: Duration(milliseconds: 800),
      child: _HeroPhoto(),
    );

    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: minHeight),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: context.responsive<double>(compact: 32, expanded: 40),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth >= _splitMinWidth) {
              return ConstrainedBox(
                constraints: BoxConstraints(minHeight: minHeight - 80),
                child: Row(
                  children: [
                    Expanded(flex: 10, child: intro),
                    const SizedBox(width: 48),
                    const Expanded(flex: 11, child: photo),
                  ],
                ),
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [intro, const SizedBox(height: 56), photo],
            );
          },
        ),
      ),
    );
  }
}

class _Intro extends StatelessWidget {
  const _Intro({required this.onSeeWork});

  final VoidCallback onSeeWork;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final greetingStyle = textTheme.displayLarge?.copyWith(
      fontSize: context.responsive<double>(compact: 44, expanded: 60),
    );
    final bodyStyle = textTheme.bodyLarge?.copyWith(
      fontSize: context.responsive<double>(compact: 18, expanded: 20),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        _IconLine(
          icon: Icons.event_available_outlined,
          text: 'Available for hire',
          style: bodyStyle,
        ),
        const SizedBox(height: 20),
        Semantics(
          header: true,
          label: "Hi, I'm ${AppStrings.firstName}",
          excludeSemantics: true,
          child: Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 14,
            runSpacing: 4,
            children: [
              Text("Hi, I'm", style: greetingStyle),
              _HighlightSweep(text: AppStrings.firstName, style: greetingStyle),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(AppStrings.title, style: textTheme.titleLarge),
        const SizedBox(height: 16),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Text(AppStrings.intro, style: bodyStyle),
        ),
        const SizedBox(height: 28),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton(
              onPressed: onSeeWork,
              child: const Text('See my Projects'),
            ),
            OutlinedButton.icon(
              onPressed: () => UrlLauncherHelper.openSiteFile(AppAssets.cvFile),
              icon: const Icon(Icons.description_outlined),
              label: const Text('See my CV'),
            ),
          ],
        ),
        const SizedBox(height: 32),
        _IconLine(
          icon: Icons.location_on_outlined,
          text: AppStrings.location,
          style: bodyStyle,
        ),
      ],
    );
  }
}

class _IconLine extends StatelessWidget {
  const _IconLine({required this.icon, required this.text, this.style});

  final IconData icon;
  final String text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 24, color: AppColors.ink),
        const SizedBox(width: 10),
        Flexible(child: Text(text, style: style)),
      ],
    );
  }
}

/// The name on a butter block that sweeps in from the start, like a
/// highlighter pen.
class _HighlightSweep extends StatefulWidget {
  const _HighlightSweep({required this.text, this.style});

  final String text;
  final TextStyle? style;

  @override
  State<_HighlightSweep> createState() => _HighlightSweepState();
}

class _HighlightSweepState extends State<_HighlightSweep>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 700),
  );
  late final CurvedAnimation _sweep = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0.3, 1, curve: AppMotion.ease),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_controller.isAnimating || _controller.isCompleted) return;
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _sweep.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: AnimatedBuilder(
            animation: _sweep,
            builder: (context, _) => FractionallySizedBox(
              alignment: AlignmentDirectional.centerStart,
              widthFactor: _sweep.value,
              child: const ColoredBox(color: AppColors.butter),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          child: Text(widget.text, style: widget.style),
        ),
      ],
    );
  }
}

/// The photo in a lime frame, tilted, with sparkles. Swings into place as
/// it appears and straightens on hover.
class _HeroPhoto extends StatelessWidget {
  const _HeroPhoto();

  static const double _maxWidth = 580;
  static const double _tilt = 3;

  @override
  Widget build(BuildContext context) {
    final frame = DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.lime,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: AspectRatio(
            aspectRatio: 5 / 4,
            child: Image.asset(
              AppAssets.heroPhoto,
              fit: BoxFit.cover,
              semanticLabel: 'Photo of ${AppStrings.name}',
            ),
          ),
        ),
      ),
    );

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: _maxWidth),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              SettleIn(
                turn: -2 * _tilt,
                child: Hoverable(
                  child: frame,
                  builder: (context, hovered, child) => AnimatedRotation(
                    turns: hovered ? 0 : _tilt / 360,
                    duration: AppMotion.enter,
                    curve: AppMotion.ease,
                    child: child,
                  ),
                ),
              ),
              const PositionedDirectional(
                top: 36,
                start: 40,
                child: Sparkle(color: AppColors.pink, size: 44),
              ),
              const PositionedDirectional(
                bottom: 72,
                end: -14,
                child: Sparkle(color: AppColors.sky, size: 52),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

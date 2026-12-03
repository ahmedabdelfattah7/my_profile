import 'package:ahmed_abdelfattah/core/constants/app_assets.dart';
import 'package:ahmed_abdelfattah/core/constants/app_strings.dart';
import 'package:ahmed_abdelfattah/core/theme/app_motion.dart';
import 'package:ahmed_abdelfattah/data/portfolio_data.dart';
import 'package:ahmed_abdelfattah/models/portfolio_section.dart';
import 'package:ahmed_abdelfattah/utils/responsive_helper.dart';
import 'package:ahmed_abdelfattah/views/home/widgets/terminal_widget.dart';
import 'package:ahmed_abdelfattah/views/shared/reveal.dart';
import 'package:flutter/material.dart';

/// The first screen: the name set large, a working terminal, and an
/// editor-style status bar along the bottom edge.
class HeroSection extends StatefulWidget {
  const HeroSection({
    required this.minHeight,
    required this.onNavigate,
    super.key,
  });

  /// Height of the viewport, so the first screen is composed as a whole.
  final double minHeight;
  final ValueChanged<PortfolioSection> onNavigate;

  @override
  State<HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<HeroSection> {
  /// Below this width the terminal moves under the text.
  static const double _splitMinWidth = 880;

  /// Bumped by the terminal's `r` command to replay the intro's entrance.
  int _reloads = 0;

  /// Keeps the terminal's session when the layout switches between the
  /// split row and the stacked column.
  final GlobalKey _terminalKey = GlobalKey(debugLabel: 'terminal');

  void _hotReload() => setState(() => _reloads++);

  @override
  Widget build(BuildContext context) {
    final verticalPadding = context.responsive<double>(
      compact: 40,
      expanded: 56,
    );
    final intro = Reveal(
      key: ValueKey(_reloads),
      child: _Intro(
        onSeeWork: () => widget.onNavigate(PortfolioSection.projects),
        onContact: () => widget.onNavigate(PortfolioSection.contact),
      ),
    );
    final terminal = Reveal(
      key: _terminalKey,
      delay: const Duration(milliseconds: 120),
      child: TerminalWidget(
        onNavigate: widget.onNavigate,
        onHotReload: _hotReload,
      ),
    );

    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: widget.minHeight),
      // In a scroll view the column is as tall as its content or the
      // viewport, whichever is larger, and spaceBetween pins the status bar
      // to the bottom of the first screen.
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(height: verticalPadding),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth >= _splitMinWidth) {
                return Row(
                  children: [
                    Expanded(flex: 11, child: intro),
                    const SizedBox(width: 56),
                    Expanded(flex: 10, child: terminal),
                  ],
                );
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [intro, const SizedBox(height: 48), terminal],
              );
            },
          ),
          Padding(
            padding: EdgeInsets.only(top: verticalPadding, bottom: 24),
            // Not revealed on scroll: it sits on the first screen's bottom
            // edge, below the reveal threshold.
            child: const _StatusBar(),
          ),
        ],
      ),
    );
  }
}

class _Intro extends StatelessWidget {
  const _Intro({required this.onSeeWork, required this.onContact});

  final VoidCallback onSeeWork;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final nameSize = context.responsive<double>(
      compact: 64,
      medium: 88,
      expanded: 104,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            const _Avatar(size: 56),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(AppStrings.title, style: theme.textTheme.titleMedium),
                  const SizedBox(height: 4),
                  Text(AppStrings.location, style: theme.textTheme.labelSmall),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 32),
        _NameReveal(
          style: theme.textTheme.displayLarge?.copyWith(fontSize: nameSize),
        ),
        const SizedBox(height: 28),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Text(AppStrings.intro, style: theme.textTheme.bodyLarge),
        ),
        const SizedBox(height: 32),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton.icon(
              onPressed: onSeeWork,
              icon: const Icon(Icons.arrow_downward_rounded, size: 18),
              label: const Text('See my work'),
            ),
            OutlinedButton(
              onPressed: onContact,
              child: const Text('Get in touch'),
            ),
          ],
        ),
      ],
    );
  }
}

/// The name rises word by word out of a mask, the hero's opening move.
class _NameReveal extends StatefulWidget {
  const _NameReveal({this.style});

  final TextStyle? style;

  @override
  State<_NameReveal> createState() => _NameRevealState();
}

class _NameRevealState extends State<_NameReveal>
    with SingleTickerProviderStateMixin {
  static final List<String> _words = AppStrings.name.split(' ');

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  );

  /// One staggered curve per word.
  late final List<CurvedAnimation> _wordProgress = [
    for (var i = 0; i < _words.length; i++)
      CurvedAnimation(
        parent: _controller,
        curve: Interval(i * 0.18, 0.6 + i * 0.18, curve: AppMotion.ease),
      ),
  ];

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
    for (final progress in _wordProgress) {
      progress.dispose();
    }
    _controller.dispose();
    super.dispose();
  }

  /// Shrinks the style until the widest word fits [maxWidth], so a word
  /// never breaks across lines.
  TextStyle? _fitted(double maxWidth) {
    final style = widget.style;
    final fontSize = style?.fontSize;
    if (style == null || fontSize == null || !maxWidth.isFinite) return style;
    final painter = TextPainter(
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
    );
    var widest = 0.0;
    for (final word in _words) {
      painter
        ..text = TextSpan(text: word, style: style)
        ..layout();
      if (painter.width > widest) widest = painter.width;
    }
    painter.dispose();
    if (widest <= maxWidth) return style;
    return style.copyWith(fontSize: fontSize * maxWidth / widest * 0.98);
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      header: true,
      label: AppStrings.name,
      excludeSemantics: true,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final style = _fitted(constraints.maxWidth);
          return Wrap(
            spacing: (style?.fontSize ?? 96) * 0.22,
            children: [
              for (final (i, word) in _words.indexed)
                _MaskedWord(
                  word: word,
                  style: style,
                  progress: _wordProgress[i],
                ),
            ],
          );
        },
      ),
    );
  }
}

class _MaskedWord extends StatelessWidget {
  const _MaskedWord({
    required this.word,
    required this.progress,
    this.style,
  });

  final String word;
  final Animation<double> progress;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: progress,
      child: Text(word, style: style, softWrap: false),
      builder: (context, child) {
        // Unclipped once settled, so no glyph edge is ever trimmed.
        if (progress.isCompleted) return child!;
        return ClipRect(
          child: FractionalTranslation(
            translation: Offset(0, 1 - progress.value),
            child: child,
          ),
        );
      },
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    final pixelRatio = MediaQuery.devicePixelRatioOf(context);
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: ColoredBox(
        // The portrait is a transparent cutout; give it a tile to sit on.
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
        child: Image.asset(
          AppAssets.profileImage,
          width: size,
          height: size,
          fit: BoxFit.cover,
          alignment: const Alignment(0, -0.4),
          cacheWidth: (size * pixelRatio).round(),
          semanticLabel: 'Portrait of ${AppStrings.name}',
        ),
      ),
    );
  }
}

/// Key facts set like an editor's status bar.
class _StatusBar extends StatelessWidget {
  const _StatusBar();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.only(top: 16),
        child: Wrap(
          spacing: 28,
          runSpacing: 10,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            const _StatusItem(label: 'open to work', live: true),
            const _StatusItem(value: '4+', label: 'years in production'),
            _StatusItem(
              value: '${PortfolioData.appsOnStores}',
              label: 'apps on the stores',
            ),
            const _StatusItem(label: 'Flutter · Dart'),
          ],
        ),
      ),
    );
  }
}

class _StatusItem extends StatelessWidget {
  const _StatusItem({required this.label, this.value, this.live = false});

  final String? value;
  final String label;

  /// Shows the green "live" dot before the label.
  final bool live;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final style = theme.textTheme.labelSmall;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (live) ...[
          DecoratedBox(
            decoration: BoxDecoration(
              color: theme.colorScheme.tertiary,
              shape: BoxShape.circle,
            ),
            child: const SizedBox.square(dimension: 8),
          ),
          const SizedBox(width: 8),
        ],
        Text.rich(
          TextSpan(
            children: [
              if (value != null)
                TextSpan(
                  text: '$value ',
                  style: TextStyle(color: theme.colorScheme.onSurface),
                ),
              TextSpan(text: label),
            ],
          ),
          style: style?.copyWith(
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
      ],
    );
  }
}

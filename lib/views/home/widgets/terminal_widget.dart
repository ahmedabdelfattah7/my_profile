import 'dart:async';

import 'package:ahmed_abdelfattah/controllers/terminal_controller.dart';
import 'package:ahmed_abdelfattah/controllers/theme_controller.dart';
import 'package:ahmed_abdelfattah/core/theme/app_colors.dart';
import 'package:ahmed_abdelfattah/core/theme/app_motion.dart';
import 'package:ahmed_abdelfattah/core/theme/app_text_styles.dart';
import 'package:ahmed_abdelfattah/models/portfolio_section.dart';
import 'package:ahmed_abdelfattah/utils/responsive_helper.dart';
import 'package:ahmed_abdelfattah/utils/url_launcher_helper.dart';
import 'package:ahmed_abdelfattah/views/shared/hoverable.dart';
import 'package:ahmed_abdelfattah/views/shared/reveal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The hero's moment: a working shell. Commands print real portfolio data,
/// `cd` scrolls the page, `theme` flips the theme and `r` hot-reloads the
/// hero. Always dark, like a real terminal.
class TerminalWidget extends ConsumerStatefulWidget {
  const TerminalWidget({
    required this.onNavigate,
    required this.onHotReload,
    super.key,
  });

  final ValueChanged<PortfolioSection> onNavigate;
  final VoidCallback onHotReload;

  @override
  ConsumerState<TerminalWidget> createState() => _TerminalWidgetState();
}

class _TerminalWidgetState extends ConsumerState<TerminalWidget> {
  static const List<String> _quickCommands = [
    'help',
    'whoami',
    'ls',
    'cd projects',
    'theme',
    'r',
  ];

  final _terminal = TerminalController();
  final _input = TextEditingController();
  final _focusNode = FocusNode(debugLabel: 'terminal input');

  /// How many welcome lines have printed while the terminal boots, or
  /// `null` once every line shows.
  int? _bootLines;
  Timer? _bootTimer;
  bool _bootStarted = false;

  /// The enclosing [Reveal]; the boot starts when the terminal enters, so
  /// on phones it plays when scrolled to rather than below the fold.
  Animation<double>? _entrance;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_bootStarted || MediaQuery.disableAnimationsOf(context)) return;
    final entrance = Reveal.animationOf(context);
    if (entrance != _entrance) {
      _entrance?.removeStatusListener(_handleEntrance);
      _entrance = entrance..addStatusListener(_handleEntrance);
    }
    _bootLines ??= 0;
    if (!entrance.isDismissed) _startBoot();
  }

  void _handleEntrance(AnimationStatus status) {
    if (!status.isDismissed) _startBoot();
  }

  void _startBoot() {
    if (_bootStarted) return;
    _bootStarted = true;
    _entrance?.removeStatusListener(_handleEntrance);
    _bootTimer = Timer.periodic(const Duration(milliseconds: 110), (_) {
      final shown = (_bootLines ?? 0) + 1;
      setState(
        () => _bootLines = shown >= _terminal.lines.length ? null : shown,
      );
      if (_bootLines == null) _bootTimer?.cancel();
    });
  }

  /// Shows every line at once, for a visitor who acts before it finishes.
  void _skipBoot() {
    _bootStarted = true;
    _entrance?.removeStatusListener(_handleEntrance);
    _bootTimer?.cancel();
    if (_bootLines != null) setState(() => _bootLines = null);
  }

  @override
  void dispose() {
    _entrance?.removeStatusListener(_handleEntrance);
    _bootTimer?.cancel();
    _terminal.dispose();
    _input.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _submitTyped(String input) {
    _focusNode.requestFocus();
    unawaited(_run(input));
  }

  Future<void> _run(String input) async {
    _skipBoot();
    _input.clear();
    final effect = _terminal.run(input);
    switch (effect) {
      case null:
        break;
      case NavigateEffect(:final section):
        widget.onNavigate(section);
      case OpenUrlEffect(:final url):
        await UrlLauncherHelper.openUrl(url);
      case ToggleThemeEffect():
        ref.read(themeControllerProvider.notifier).toggleTheme();
      case HotReloadEffect():
        final stopwatch = Stopwatch()..start();
        widget.onHotReload();
        await SchedulerBinding.instance.endOfFrame;
        if (!mounted) return;
        _terminal.print(
          'Reloaded in ${stopwatch.elapsedMilliseconds}ms.',
          kind: TerminalLineKind.accent,
        );
    }
  }

  void _showHistory(String? command) {
    if (command == null) return;
    _input.value = TextEditingValue(
      text: command,
      selection: TextSelection.collapsed(offset: command.length),
    );
  }

  @override
  Widget build(BuildContext context) {
    final style = AppTextStyles.mono().copyWith(
      fontSize: 13,
      height: 1.7,
      color: AppColors.terminalText,
    );
    final outputHeight = context.isCompact ? 280.0 : 336.0;

    return Semantics(
      container: true,
      label: 'Interactive terminal. Type help for the commands.',
      child: Container(
        constraints: const BoxConstraints(maxWidth: 560),
        decoration: BoxDecoration(
          color: AppColors.terminalBackground,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.18),
              blurRadius: 32,
              offset: const Offset(0, 16),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            _TitleBar(style: style),
            GestureDetector(
              onTap: _focusNode.requestFocus,
              behavior: HitTestBehavior.opaque,
              child: SizedBox(
                height: outputHeight,
                // The newest lines stay at the bottom; older ones scroll off
                // the top. No nested scrollable, so the page scroll is never
                // captured by the terminal.
                child: ClipRect(
                  child: OverflowBox(
                    alignment: Alignment.bottomLeft,
                    maxHeight: double.infinity,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                      child: DefaultTextStyle(
                        style: style,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ListenableBuilder(
                              listenable: _terminal,
                              builder: (context, _) => ExcludeSemantics(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    for (final line in _terminal.lines.take(
                                      _bootLines ?? TerminalController.maxLines,
                                    ))
                                      _Line(line: line),
                                  ],
                                ),
                              ),
                            ),
                            _Prompt(
                              style: style,
                              controller: _input,
                              focusNode: _focusNode,
                              onSubmitted: _submitTyped,
                              onHistoryBack: () =>
                                  _showHistory(_terminal.previousCommand()),
                              onHistoryForward: () =>
                                  _showHistory(_terminal.nextCommand()),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            _QuickCommands(
              commands: _quickCommands,
              style: style,
              onRun: (command) => unawaited(_run(command)),
            ),
          ],
        ),
      ),
    );
  }
}

class _TitleBar extends StatelessWidget {
  const _TitleBar({required this.style});

  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.terminalBar,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            const _Dot(color: AppColors.terminalRed),
            const SizedBox(width: 8),
            const _Dot(color: AppColors.terminalAmber),
            const SizedBox(width: 8),
            const _Dot(color: AppColors.terminalGreen),
            Expanded(
              child: Text(
                '~/portfolio — zsh',
                textAlign: TextAlign.center,
                style: style.copyWith(
                  fontSize: 12,
                  color: AppColors.darkTextMuted,
                ),
              ),
            ),
            // Balances the dots so the title is truly centred.
            const SizedBox(width: 52),
          ],
        ),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.line});

  final TerminalLine line;

  @override
  Widget build(BuildContext context) {
    return switch (line.kind) {
      TerminalLineKind.input => Text.rich(
        TextSpan(
          children: [
            const TextSpan(
              text: '❯ ',
              style: TextStyle(color: AppColors.goldOnDark),
            ),
            TextSpan(
              text: line.text,
              style: const TextStyle(color: AppColors.terminalCommand),
            ),
          ],
        ),
      ),
      TerminalLineKind.output => Text(line.text),
      TerminalLineKind.accent => Text(
        line.text,
        style: const TextStyle(color: AppColors.goldOnDark),
      ),
      TerminalLineKind.error => Text(
        line.text,
        style: const TextStyle(color: AppColors.terminalRed),
      ),
    };
  }
}

class _Prompt extends StatelessWidget {
  const _Prompt({
    required this.style,
    required this.controller,
    required this.focusNode,
    required this.onSubmitted,
    required this.onHistoryBack,
    required this.onHistoryForward,
  });

  final TextStyle style;
  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onSubmitted;
  final VoidCallback onHistoryBack;
  final VoidCallback onHistoryForward;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text('❯ ', style: style.copyWith(color: AppColors.goldOnDark)),
        Expanded(
          child: CallbackShortcuts(
            bindings: {
              const SingleActivator(LogicalKeyboardKey.arrowUp): onHistoryBack,
              const SingleActivator(LogicalKeyboardKey.arrowDown):
                  onHistoryForward,
            },
            child: TextField(
              controller: controller,
              focusNode: focusNode,
              onSubmitted: onSubmitted,
              style: style.copyWith(color: AppColors.terminalCommand),
              cursorColor: AppColors.goldOnDark,
              cursorWidth: 8,
              cursorHeight: 16,
              autocorrect: false,
              enableSuggestions: false,
              textInputAction: TextInputAction.go,
              decoration: InputDecoration.collapsed(
                hintText: 'type a command',
                hintStyle: style.copyWith(color: AppColors.darkTextMuted),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Tap targets for visitors without a keyboard.
class _QuickCommands extends StatelessWidget {
  const _QuickCommands({
    required this.commands,
    required this.style,
    required this.onRun,
  });

  final List<String> commands;
  final TextStyle style;
  final ValueChanged<String> onRun;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.white.withValues(alpha: 0.06)),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
        child: Wrap(
          spacing: 4,
          runSpacing: 4,
          children: [
            for (final command in commands)
              _QuickCommand(
                label: command,
                style: style,
                onTap: () => onRun(command),
              ),
          ],
        ),
      ),
    );
  }
}

class _QuickCommand extends StatelessWidget {
  const _QuickCommand({
    required this.label,
    required this.style,
    required this.onTap,
  });

  final String label;
  final TextStyle style;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Run $label',
      excludeSemantics: true,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(6),
          hoverColor: Colors.transparent,
          child: Hoverable(
            builder: (context, hovered, _) => AnimatedContainer(
              duration: AppMotion.fast,
              curve: AppMotion.ease,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: hovered ? 0.08 : 0.03),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                label,
                style: style.copyWith(
                  fontSize: 12,
                  height: 1.4,
                  color: hovered
                      ? AppColors.terminalCommand
                      : AppColors.darkTextSecondary,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: const SizedBox.square(dimension: 12),
    );
  }
}

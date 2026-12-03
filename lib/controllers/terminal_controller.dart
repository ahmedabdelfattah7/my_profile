import 'package:ahmed_abdelfattah/core/constants/app_strings.dart';
import 'package:ahmed_abdelfattah/data/portfolio_data.dart';
import 'package:ahmed_abdelfattah/models/portfolio_section.dart';
import 'package:flutter/foundation.dart';

/// How a terminal line is styled.
enum TerminalLineKind {
  /// A command the visitor typed, shown after the prompt.
  input,

  /// Plain output.
  output,

  /// Output worth noticing: headings, hints, success messages.
  accent,

  /// Errors such as an unknown command.
  error,
}

@immutable
final class TerminalLine {
  const TerminalLine(this.text, [this.kind = TerminalLineKind.output]);

  final String text;
  final TerminalLineKind kind;
}

/// Something a command asks the page to do beyond printing text.
sealed class TerminalEffect {
  const TerminalEffect();
}

final class NavigateEffect extends TerminalEffect {
  const NavigateEffect(this.section);

  final PortfolioSection section;
}

final class OpenUrlEffect extends TerminalEffect {
  const OpenUrlEffect(this.url);

  final String url;
}

final class ToggleThemeEffect extends TerminalEffect {
  const ToggleThemeEffect();
}

final class HotReloadEffect extends TerminalEffect {
  const HotReloadEffect();
}

/// The hero's mini shell: parses commands, keeps the scrollback and the
/// command history. It prints only what the portfolio data says, and leaves
/// side effects ([TerminalEffect]) to the widget.
class TerminalController extends ChangeNotifier {
  TerminalController() {
    _lines.addAll(_welcome);
  }

  /// Older lines are dropped past this, so the scrollback stays cheap.
  static const int maxLines = 200;

  static const Map<String, String> commands = {
    'help': 'list commands',
    'whoami': 'who is this',
    'about': 'the short version',
    'ls': 'list sections',
    'cd <section>': 'jump to a section',
    'projects': 'apps I have shipped',
    'experience': 'where I have worked',
    'skills': 'what I work with',
    'contact': 'how to reach me',
    'open <github|linkedin|email>': 'open a link',
    'theme': 'switch light and dark',
    'r | reload': 'hot reload the hero',
    'clear': 'clear the screen',
  };

  static final List<TerminalLine> _welcome = [
    for (final line in AppStrings.terminalJoke.trim().split('\n'))
      if (line.startsWith(r'$ '))
        TerminalLine(line.substring(2), TerminalLineKind.input)
      else
        TerminalLine(line),
    const TerminalLine(''),
    const TerminalLine("Type 'help' to look around.", TerminalLineKind.accent),
  ];

  final List<TerminalLine> _lines = [];
  final List<String> _history = [];

  /// Index into [_history] while browsing it with the arrow keys.
  int? _historyIndex;

  List<TerminalLine> get lines => List.unmodifiable(_lines);

  /// Runs [input], prints its output and returns the effect, if any.
  TerminalEffect? run(String input) {
    final trimmed = input.trim();
    _historyIndex = null;
    _lines.add(TerminalLine(trimmed, TerminalLineKind.input));
    if (trimmed.isEmpty) {
      _commit();
      return null;
    }
    if (_history.isEmpty || _history.last != trimmed) _history.add(trimmed);

    final parts = trimmed.split(RegExp(r'\s+'));
    final command = parts.first.toLowerCase();
    final argument = parts.length > 1 ? parts[1].toLowerCase() : null;

    final effect = switch (command) {
      'help' => _help(),
      'whoami' => _print([
        const TerminalLine(AppStrings.name, TerminalLineKind.accent),
        const TerminalLine(AppStrings.title),
        const TerminalLine(AppStrings.location),
      ]),
      'about' => _print([const TerminalLine(AppStrings.summary)]),
      'ls' => _print([
        TerminalLine(
          PortfolioSection.values
              .where((s) => s != PortfolioSection.home)
              .map((s) => '${s.name}/')
              .join('  '),
          TerminalLineKind.accent,
        ),
      ]),
      'cd' => _changeDirectory(argument),
      'projects' => _projects(),
      'experience' => _experience(),
      'skills' => _skills(),
      'contact' => _print([
        const TerminalLine('email     ${AppStrings.email}'),
        const TerminalLine('phone     ${AppStrings.phone}'),
        const TerminalLine('location  ${AppStrings.location}'),
        const TerminalLine("Try 'open email'.", TerminalLineKind.accent),
      ]),
      'open' => _open(argument),
      'theme' => _effect(
        const ToggleThemeEffect(),
        'Theme switched.',
      ),
      'r' || 'reload' => _effect(
        const HotReloadEffect(),
        'Performing hot reload...',
      ),
      'clear' => _clear(),
      'sudo' => _print([
        const TerminalLine(
          'guest is not in the sudoers file. This incident will be reported.',
          TerminalLineKind.error,
        ),
      ]),
      _ => _print([
        TerminalLine(
          'zsh: command not found: $command',
          TerminalLineKind.error,
        ),
        const TerminalLine(
          "Type 'help' for the list.",
          TerminalLineKind.accent,
        ),
      ]),
    };
    _commit();
    return effect;
  }

  /// Prints a line produced after a command finished, such as a timing.
  void print(String text, {TerminalLineKind kind = TerminalLineKind.output}) {
    _lines.add(TerminalLine(text, kind));
    _commit();
  }

  /// The previous command in the history, or `null` at the oldest one.
  String? previousCommand() {
    if (_history.isEmpty) return null;
    final index = (_historyIndex ?? _history.length) - 1;
    if (index < 0) return _history.first;
    _historyIndex = index;
    return _history[index];
  }

  /// The next command in the history; an empty string past the newest one.
  String? nextCommand() {
    final index = _historyIndex;
    if (index == null) return null;
    if (index + 1 >= _history.length) {
      _historyIndex = null;
      return '';
    }
    _historyIndex = index + 1;
    return _history[index + 1];
  }

  TerminalEffect? _print(List<TerminalLine> lines) {
    _lines.addAll(lines);
    return null;
  }

  TerminalEffect _effect(TerminalEffect effect, String message) {
    _lines.add(TerminalLine(message, TerminalLineKind.accent));
    return effect;
  }

  TerminalEffect? _help() {
    final width = commands.keys.fold(0, (w, c) => c.length > w ? c.length : w);
    return _print([
      for (final MapEntry(key: command, value: description) in commands.entries)
        TerminalLine('${command.padRight(width + 2)}$description'),
    ]);
  }

  TerminalEffect? _changeDirectory(String? argument) {
    final name = switch (argument) {
      null || '~' || '/' || '..' => 'home',
      final value => value.replaceAll('/', ''),
    };
    final section = PortfolioSection.values.asNameMap()[name];
    if (section == null) {
      return _print([
        TerminalLine(
          'cd: no such section: $argument',
          TerminalLineKind.error,
        ),
      ]);
    }
    return _effect(NavigateEffect(section), 'Opening ${section.label}...');
  }

  TerminalEffect? _projects() {
    return _print([
      for (final group in PortfolioData.projectGroups) ...[
        TerminalLine(group.name, TerminalLineKind.accent),
        for (final project in group.projects)
          TerminalLine(
            '  ${project.name.padRight(14)}${project.platforms}'
            '${project.isInDevelopment ? '  (in development)' : ''}',
          ),
      ],
    ]);
  }

  TerminalEffect? _experience() {
    return _print([
      for (final role in PortfolioData.experience)
        TerminalLine(
          '${role.company.padRight(14)}${role.period ?? role.role}',
          role.isCurrent ? TerminalLineKind.accent : TerminalLineKind.output,
        ),
    ]);
  }

  TerminalEffect? _skills() {
    return _print([
      for (final group in PortfolioData.skills)
        TerminalLine('${group.name}: ${group.skills.join(', ')}'),
    ]);
  }

  TerminalEffect? _open(String? target) {
    final url = switch (target) {
      'github' => AppStrings.githubUrl,
      'linkedin' => AppStrings.linkedinUrl,
      'email' || 'mail' => 'mailto:${AppStrings.email}',
      _ => null,
    };
    if (url == null) {
      return _print([
        const TerminalLine(
          'usage: open <github|linkedin|email>',
          TerminalLineKind.error,
        ),
      ]);
    }
    return _effect(OpenUrlEffect(url), 'Opening $target...');
  }

  TerminalEffect? _clear() {
    _lines.clear();
    return null;
  }

  void _commit() {
    if (_lines.length > maxLines) {
      _lines.removeRange(0, _lines.length - maxLines);
    }
    notifyListeners();
  }
}

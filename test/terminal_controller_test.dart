import 'package:ahmed_abdelfattah/controllers/terminal_controller.dart';
import 'package:ahmed_abdelfattah/core/constants/app_strings.dart';
import 'package:ahmed_abdelfattah/data/portfolio_data.dart';
import 'package:ahmed_abdelfattah/models/portfolio_section.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late TerminalController terminal;

  setUp(() => terminal = TerminalController());
  tearDown(() => terminal.dispose());

  Iterable<String> textOf(Iterable<TerminalLine> lines) =>
      lines.map((line) => line.text);

  test('starts with the joke and a hint', () {
    expect(terminal.lines.first.kind, TerminalLineKind.input);
    expect(textOf(terminal.lines), contains("Type 'help' to look around."));
  });

  test('help lists every command and has no effect', () {
    final before = terminal.lines.length;
    final effect = terminal.run('help');

    expect(effect, isNull);
    final output = terminal.lines.skip(before + 1).toList();
    expect(output, hasLength(TerminalController.commands.length));
    for (final command in TerminalController.commands.keys) {
      expect(output.any((line) => line.text.startsWith(command)), isTrue);
    }
  });

  test('commands are case-insensitive and echo the input', () {
    terminal.run('  WhoAmI ');

    expect(
      textOf(terminal.lines),
      containsAllInOrder(['WhoAmI', AppStrings.name]),
    );
  });

  test('cd navigates to a known section', () {
    final effect = terminal.run('cd projects/');

    expect(effect, isA<NavigateEffect>());
    expect((effect! as NavigateEffect).section, PortfolioSection.projects);
  });

  test('cd with no argument goes home', () {
    final effect = terminal.run('cd');

    expect((effect! as NavigateEffect).section, PortfolioSection.home);
  });

  test('cd to an unknown section prints an error', () {
    final effect = terminal.run('cd nowhere');

    expect(effect, isNull);
    expect(terminal.lines.last.kind, TerminalLineKind.error);
  });

  test('open returns the link for known targets only', () {
    final github = terminal.run('open github');
    expect((github! as OpenUrlEffect).url, AppStrings.githubUrl);

    final email = terminal.run('open email');
    expect((email! as OpenUrlEffect).url, 'mailto:${AppStrings.email}');

    expect(terminal.run('open twitter'), isNull);
    expect(terminal.lines.last.kind, TerminalLineKind.error);
  });

  test('theme and r return their effects', () {
    expect(terminal.run('theme'), isA<ToggleThemeEffect>());
    expect(terminal.run('r'), isA<HotReloadEffect>());
  });

  test('projects prints every project from the data', () {
    terminal.run('projects');

    final output = textOf(terminal.lines).join('\n');
    for (final project in PortfolioData.projects) {
      expect(output, contains(project.name));
    }
  });

  test('unknown commands say so', () {
    terminal.run('rm -rf /');

    expect(
      textOf(terminal.lines),
      contains('zsh: command not found: rm'),
    );
  });

  test('clear empties the screen', () {
    terminal.run('clear');

    expect(terminal.lines, isEmpty);
  });

  test('history walks back and forward through commands', () {
    terminal
      ..run('ls')
      ..run('whoami');

    expect(terminal.previousCommand(), 'whoami');
    expect(terminal.previousCommand(), 'ls');
    expect(terminal.previousCommand(), 'ls');
    expect(terminal.nextCommand(), 'whoami');
    expect(terminal.nextCommand(), '');
    expect(terminal.nextCommand(), isNull);
  });

  test('scrollback is capped', () {
    for (var i = 0; i < TerminalController.maxLines; i++) {
      terminal.run('ls');
    }

    expect(terminal.lines, hasLength(TerminalController.maxLines));
  });

  test('notifies listeners when lines change', () {
    var notified = 0;
    terminal
      ..addListener(() => notified++)
      ..run('ls')
      ..print('done');

    expect(notified, 2);
  });
}

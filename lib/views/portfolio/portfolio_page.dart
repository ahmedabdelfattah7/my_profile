import 'dart:async';

import 'package:ahmed_abdelfattah/core/theme/app_motion.dart';
import 'package:ahmed_abdelfattah/models/portfolio_section.dart';
import 'package:ahmed_abdelfattah/utils/responsive_helper.dart';
import 'package:ahmed_abdelfattah/views/about/about_section.dart';
import 'package:ahmed_abdelfattah/views/contact/contact_section.dart';
import 'package:ahmed_abdelfattah/views/experience/experience_section.dart';
import 'package:ahmed_abdelfattah/views/home/widgets/hero_section.dart';
import 'package:ahmed_abdelfattah/views/portfolio/widgets/pill_nav_bar.dart';
import 'package:ahmed_abdelfattah/views/projects/projects_section.dart';
import 'package:ahmed_abdelfattah/views/services/services_section.dart';
import 'package:ahmed_abdelfattah/views/shared/doodles.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:go_router/go_router.dart';

/// The whole portfolio as one scrolling page under a floating navigation
/// bar.
///
/// [section] comes from the URL. When it changes (navigation, a deep link,
/// the browser's back button) the page scrolls to it. Scrolling by hand
/// updates the highlighted navigation link but not the URL, so the browser
/// history only records deliberate navigation.
class PortfolioPage extends StatefulWidget {
  const PortfolioPage({required this.section, super.key});

  final PortfolioSection section;

  /// Maximum width of the content column and the navigation bar.
  static const double contentMaxWidth = 1136;

  /// Gap between the top of the window and the navigation bar.
  static const double _navTop = 14;

  /// Space at the top of the page that the navigation bar covers.
  static const double navClearance = _navTop + PillNavBar.height + 8;

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final _scrollController = ScrollController();
  final Map<PortfolioSection, GlobalKey> _sectionKeys = {
    for (final section in PortfolioSection.values)
      section: GlobalKey(debugLabel: section.name),
  };
  late final ValueNotifier<PortfolioSection> _activeSection = ValueNotifier(
    widget.section,
  );

  /// Set while a programmatic scroll runs, so the highlight does not flicker
  /// through every section it passes.
  PortfolioSection? _scrollTarget;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_handleScroll);
    if (widget.section != PortfolioSection.home) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => _scrollTo(widget.section, animate: false),
      );
    }
  }

  @override
  void didUpdateWidget(PortfolioPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.section != oldWidget.section &&
        widget.section != _scrollTarget) {
      unawaited(_scrollTo(widget.section));
    }
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_handleScroll)
      ..dispose();
    _activeSection.dispose();
    super.dispose();
  }

  void _handleScroll() {
    if (_scrollTarget == null) {
      _activeSection.value = _sectionAt(_scrollController.position);
    }
  }

  PortfolioSection _sectionAt(ScrollPosition position) {
    if (position.pixels >= position.maxScrollExtent - 1) {
      return PortfolioSection.values.last;
    }
    final anchor = position.pixels + position.viewportDimension * 0.35;
    var current = PortfolioSection.home;
    for (final section in PortfolioSection.values) {
      final top = _offsetOf(section);
      if (top != null && top <= anchor) current = section;
    }
    return current;
  }

  /// Scroll offset that puts [section] just below the navigation bar.
  double? _offsetOf(PortfolioSection section) {
    final box = _sectionKeys[section]!.currentContext?.findRenderObject();
    if (box == null || !box.attached) return null;
    final top = RenderAbstractViewport.of(box).getOffsetToReveal(box, 0).offset;
    return top - PortfolioPage.navClearance;
  }

  Future<void> _scrollTo(
    PortfolioSection section, {
    bool animate = true,
  }) async {
    final offset = _offsetOf(section);
    if (offset == null || !_scrollController.hasClients) return;
    _scrollTarget = section;
    _activeSection.value = section;
    final position = _scrollController.position;
    final target = section == PortfolioSection.home
        ? 0.0
        : offset.clamp(0.0, position.maxScrollExtent);
    if (animate && !MediaQuery.disableAnimationsOf(context)) {
      await _scrollController.animateTo(
        target,
        duration: AppMotion.scroll,
        curve: AppMotion.ease,
      );
    } else {
      _scrollController.jumpTo(target);
    }
    if (mounted && _scrollTarget == section) _scrollTarget = null;
  }

  /// Navigation entry point for the bar, the menu and in-page buttons.
  void _select(PortfolioSection section) {
    unawaited(_scrollTo(section));
    if (section != widget.section) context.go(section.path);
  }

  Widget _anchor(PortfolioSection section, Widget child) =>
      KeyedSubtree(key: _sectionKeys[section], child: child);

  @override
  Widget build(BuildContext context) {
    final padding = context.pagePadding;
    final contentWidth = PortfolioPage.contentMaxWidth + padding * 2;

    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(child: DotGridBackground()),
          LayoutBuilder(
            builder: (context, constraints) => SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: [
                  Center(
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: contentWidth),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: padding),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            const SizedBox(height: PortfolioPage.navClearance),
                            _anchor(
                              PortfolioSection.home,
                              HeroSection(
                                minHeight:
                                    constraints.maxHeight -
                                    PortfolioPage.navClearance,
                                onNavigate: _select,
                              ),
                            ),
                            _anchor(
                              PortfolioSection.projects,
                              const ProjectsSection(),
                            ),
                            _anchor(
                              PortfolioSection.services,
                              const ServicesSection(),
                            ),
                            _anchor(
                              PortfolioSection.experience,
                              const ExperienceSection(),
                            ),
                            _anchor(
                              PortfolioSection.about,
                              AboutSection(onNavigate: _select),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: context.sectionSpacing / 2),
                  _anchor(
                    PortfolioSection.contact,
                    ContactSection(
                      contentWidth: contentWidth,
                      onNavigate: _select,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: PortfolioPage._navTop,
            left: 0,
            right: 0,
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: contentWidth),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: padding / 2),
                  child: PillNavBar(
                    activeSection: _activeSection,
                    onSelect: _select,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

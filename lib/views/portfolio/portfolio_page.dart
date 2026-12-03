import 'dart:async';

import 'package:ahmed_abdelfattah/core/theme/app_motion.dart';
import 'package:ahmed_abdelfattah/models/portfolio_section.dart';
import 'package:ahmed_abdelfattah/utils/responsive_helper.dart';
import 'package:ahmed_abdelfattah/views/about/about_section.dart';
import 'package:ahmed_abdelfattah/views/contact/contact_section.dart';
import 'package:ahmed_abdelfattah/views/experience/experience_section.dart';
import 'package:ahmed_abdelfattah/views/home/widgets/hero_section.dart';
import 'package:ahmed_abdelfattah/views/portfolio/widgets/compact_header.dart';
import 'package:ahmed_abdelfattah/views/portfolio/widgets/scroll_chrome.dart';
import 'package:ahmed_abdelfattah/views/projects/projects_section.dart';
import 'package:ahmed_abdelfattah/views/shared/side_navigation.dart';
import 'package:ahmed_abdelfattah/views/shared/tech_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:go_router/go_router.dart';

/// The whole portfolio as one scrolling page.
///
/// [section] comes from the URL. When it changes (navigation, a deep link,
/// the browser's back button) the page scrolls to it. Scrolling by hand
/// updates the highlighted navigation item but not the URL, so the browser
/// history only records deliberate navigation.
class PortfolioPage extends StatefulWidget {
  const PortfolioPage({required this.section, super.key});

  final PortfolioSection section;

  /// Maximum width of the readable content column.
  static const double contentMaxWidth = 1120;

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  final _scrollController = ScrollController();
  final Map<PortfolioSection, GlobalKey> _sectionKeys = {
    for (final section in PortfolioSection.values)
      section: GlobalKey(debugLabel: section.name),
  };
  late final ValueNotifier<PortfolioSection> _activeSection = ValueNotifier(
    widget.section,
  );
  final ValueNotifier<bool> _showBackToTop = ValueNotifier(false);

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
    _showBackToTop.dispose();
    super.dispose();
  }

  void _handleScroll() {
    final position = _scrollController.position;
    _showBackToTop.value = position.pixels > position.viewportDimension * 0.8;
    if (_scrollTarget == null) _activeSection.value = _sectionAt(position);
  }

  PortfolioSection _sectionAt(ScrollPosition position) {
    if (position.pixels >= position.maxScrollExtent - 1) {
      return PortfolioSection.values.last;
    }
    final anchor = position.pixels + position.viewportDimension * 0.35;
    var current = PortfolioSection.home;
    for (final section in PortfolioSection.values) {
      final top = _scrollOffsetOf(section);
      if (top != null && top <= anchor) current = section;
    }
    return current;
  }

  double? _scrollOffsetOf(PortfolioSection section) {
    final box = _sectionKeys[section]!.currentContext?.findRenderObject();
    if (box == null || !box.attached) return null;
    return RenderAbstractViewport.of(box).getOffsetToReveal(box, 0).offset;
  }

  Future<void> _scrollTo(
    PortfolioSection section, {
    bool animate = true,
  }) async {
    final target = _sectionKeys[section]!.currentContext;
    if (target == null) return;
    _scrollTarget = section;
    _activeSection.value = section;
    final duration = animate && !MediaQuery.disableAnimationsOf(context)
        ? AppMotion.scroll
        : Duration.zero;
    await Scrollable.ensureVisible(
      target,
      duration: duration,
      curve: AppMotion.ease,
    );
    if (mounted && _scrollTarget == section) _scrollTarget = null;
  }

  /// Navigation entry point for the sidebar, drawer and in-page buttons.
  void _select(PortfolioSection section) {
    _scaffoldKey.currentState?.closeDrawer();
    unawaited(_scrollTo(section));
    if (section != widget.section) context.go(section.path);
  }

  @override
  Widget build(BuildContext context) {
    final expanded = context.isExpanded;
    final navigation = SideNavigation(
      activeSection: _activeSection,
      onSelect: _select,
    );

    return Scaffold(
      key: _scaffoldKey,
      drawer: expanded ? null : Drawer(child: navigation),
      body: Stack(
        children: [
          const Positioned.fill(child: TechBackground()),
          Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (expanded) navigation,
              Expanded(
                child: Column(
                  children: [
                    if (!expanded)
                      CompactHeader(
                        onMenuPressed: () =>
                            _scaffoldKey.currentState?.openDrawer(),
                        onNamePressed: () => _select(PortfolioSection.home),
                      ),
                    Expanded(child: _buildScrollArea(context)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildScrollArea(BuildContext context) {
    final padding = context.pagePadding;
    return LayoutBuilder(
      builder: (context, constraints) => Stack(
        children: [
          // The scroll view spans the full width so the wheel and the
          // scrollbar work anywhere, not just over the content column.
          SingleChildScrollView(
            controller: _scrollController,
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  maxWidth: PortfolioPage.contentMaxWidth + padding * 2,
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: padding),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      KeyedSubtree(
                        key: _sectionKeys[PortfolioSection.home],
                        child: HeroSection(
                          minHeight: constraints.maxHeight,
                          onNavigate: _select,
                        ),
                      ),
                      KeyedSubtree(
                        key: _sectionKeys[PortfolioSection.projects],
                        child: const ProjectsSection(),
                      ),
                      KeyedSubtree(
                        key: _sectionKeys[PortfolioSection.experience],
                        child: const ExperienceSection(),
                      ),
                      KeyedSubtree(
                        key: _sectionKeys[PortfolioSection.about],
                        child: const AboutSection(),
                      ),
                      KeyedSubtree(
                        key: _sectionKeys[PortfolioSection.contact],
                        child: const ContactSection(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: ScrollProgressBar(controller: _scrollController),
          ),
          PositionedDirectional(
            end: 20,
            bottom: 20,
            child: SafeArea(
              child: BackToTopButton(
                visible: _showBackToTop,
                onPressed: () => _select(PortfolioSection.home),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

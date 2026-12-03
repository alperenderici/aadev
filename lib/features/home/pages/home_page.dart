import 'package:flutter/material.dart';
import 'package:aad/features/portfolio/sections/beyond.dart';
import 'package:aad/features/portfolio/sections/contact.dart';
import 'package:aad/features/portfolio/sections/hero.dart';
import 'package:aad/features/portfolio/sections/index_sheet.dart';
import 'package:aad/features/portfolio/sections/notes.dart';
import 'package:aad/features/portfolio/sections/proofs.dart';
import 'package:aad/features/portfolio/sections/ticker.dart';
import 'package:aad/features/portfolio/sections/top_bar.dart';
import 'package:aad/features/portfolio/sections/work.dart';

/// Home page widget
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  final ValueNotifier<double> _progress = ValueNotifier(0);
  final Map<String, GlobalKey> _sectionKeys = {
    for (final id in kSheetSections) id: GlobalKey(),
  };

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      final position = _scrollController.position;
      _progress.value = position.maxScrollExtent <= 0
          ? 0
          : (position.pixels / position.maxScrollExtent).clamp(0, 1);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Widget section(String id, Widget child) =>
        KeyedSubtree(key: _sectionKeys[id], child: child);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            TopBar(
              onNavigate: _scrollToSection,
              onHome: () => _scrollController.animateTo(
                0,
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeInOut,
              ),
              progress: _progress,
            ),
            Expanded(
              child: SingleChildScrollView(
                controller: _scrollController,
                child: Column(
                  children: [
                    SheetHero(
                      onWork: () => _scrollToSection('work'),
                      onContact: () => _scrollToSection('contact'),
                    ),
                    const Ticker(),
                    section('work', const WorkSection()),
                    section('index', const IndexSection()),
                    section('notes', const NotesSection()),
                    section('proofs', const ProofsSection()),
                    section('contact', const ContactSection()),
                    const BeyondSection(),
                    const SheetFooter(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _scrollToSection(String section) {
    final target = _sectionKeys[section]?.currentContext;
    if (target != null) {
      Scrollable.ensureVisible(
        target,
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOut,
      );
    }
  }
}

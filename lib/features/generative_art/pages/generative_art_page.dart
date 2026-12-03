import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:aad/features/generative_art/models/art_type.dart';
import 'package:aad/features/generative_art/widgets/art_panel.dart';
import 'package:aad/features/generative_art/widgets/art_theme.dart';
import 'package:aad/features/generative_art/widgets/generative_art_canvas.dart';
import 'package:aad/shared/widgets/aad_mark.dart';

/// d_art: a small instrument for playing with generative pieces.
///
/// A list of works, a stage and a panel of parameters; the interface can be
/// hidden to look at a piece on its own.
class GenerativeArtPage extends StatefulWidget {
  const GenerativeArtPage({super.key});

  @override
  State<GenerativeArtPage> createState() => _GenerativeArtPageState();
}

class _GenerativeArtPageState extends State<GenerativeArtPage> {
  final math.Random _random = math.Random();

  /// Current parameter values of every work, in the order of its specs
  final Map<ArtType, List<double>> _values = {
    for (final type in ArtType.values)
      type: [for (final param in artWorks[type]!.params) param.initial],
  };

  ArtType _type = ArtType.frame;
  bool? _paused;
  bool _zen = false;
  bool _panelOpen = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Start still for visitors who asked for less motion
    _paused ??= MediaQuery.disableAnimationsOf(context);
  }

  void _step(int delta) {
    const types = ArtType.values;
    setState(() => _type = types[(_type.index + delta) % types.length]);
  }

  void _togglePause() => setState(() => _paused = !_paused!);

  void _toggleZen() => setState(() => _zen = !_zen);

  void _shuffle() {
    setState(() {
      _values[_type] = [
        for (final param in artWorks[_type]!.params)
          param.min + _random.nextDouble() * (param.max - param.min),
      ];
    });
  }

  void _reset() {
    setState(() {
      _values[_type] = [
        for (final param in artWorks[_type]!.params) param.initial,
      ];
    });
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final key = event.logicalKey;
    // Leave arrows and space to a focused button or slider
    final free = node.hasPrimaryFocus;

    if (free && key == LogicalKeyboardKey.arrowRight) {
      _step(1);
    } else if (free && key == LogicalKeyboardKey.arrowLeft) {
      _step(-1);
    } else if (free && key == LogicalKeyboardKey.space) {
      _togglePause();
    } else if (key == LogicalKeyboardKey.keyR) {
      _shuffle();
    } else if (key == LogicalKeyboardKey.keyH ||
        (_zen && key == LogicalKeyboardKey.escape)) {
      _toggleZen();
    } else {
      return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }

  /// The hue the interface borrows from the piece on stage
  Color get _accent {
    final hue = _values[_type]!.last;
    return HSVColor.fromAHSV(
      1,
      hue > 0 ? hue % 360 : artWorks[_type]!.baseHue,
      0.6,
      1,
    ).toColor();
  }

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= 1000;
    final accent = _accent;

    final panel = ArtPanel(
      work: artWorks[_type]!,
      values: _values[_type]!,
      accent: accent,
      onChanged: (index, value) => setState(() {
        _values[_type] = [..._values[_type]!]..[index] = value;
      }),
      onShuffle: _shuffle,
      onReset: _reset,
    );

    final stage = _Stage(
      type: _type,
      accent: accent,
      paused: _paused!,
      zen: _zen,
      showCaption: !_zen && (wide || !_panelOpen),
      onPause: _togglePause,
      onShuffle: _shuffle,
      onZen: _toggleZen,
      canvas: _canvas(),
    );

    return Theme(
      data: ThemeData.dark(useMaterial3: true),
      child: Focus(
        autofocus: true,
        onKeyEvent: _onKey,
        child: Scaffold(
          backgroundColor: ArtTheme.background,
          body: SafeArea(
            child: wide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (!_zen)
                        _Rail(
                          selected: _type,
                          accent: accent,
                          onSelect: (type) => setState(() => _type = type),
                        ),
                      // Keyed so the piece survives hiding the interface
                      Expanded(
                        key: const ValueKey('stage'),
                        child: Padding(
                          padding: EdgeInsets.all(_zen ? 0 : 12),
                          child: stage,
                        ),
                      ),
                      if (!_zen)
                        SizedBox(
                          width: 300,
                          child: SingleChildScrollView(child: panel),
                        ),
                    ],
                  )
                : Column(
                    children: [
                      if (!_zen)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 8, 8, 8),
                          child: Row(
                            spacing: 14,
                            children: [
                              const AadMark(color: ArtTheme.text),
                              Text('d_art', style: ArtTheme.title(22)),
                              const Spacer(),
                              IconButton(
                                tooltip: 'Parameters',
                                isSelected: _panelOpen,
                                color: _panelOpen ? accent : ArtTheme.text,
                                onPressed: () =>
                                    setState(() => _panelOpen = !_panelOpen),
                                icon: const Icon(Icons.tune),
                              ),
                            ],
                          ),
                        ),
                      Expanded(
                        key: const ValueKey('stage'),
                        child: Padding(
                          padding: EdgeInsets.all(_zen ? 0 : 8),
                          child: stage,
                        ),
                      ),
                      if (!_zen && _panelOpen)
                        ConstrainedBox(
                          constraints: BoxConstraints(
                            maxHeight: MediaQuery.sizeOf(context).height * 0.38,
                          ),
                          child: SingleChildScrollView(child: panel),
                        ),
                      if (!_zen)
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          padding: const EdgeInsets.fromLTRB(8, 4, 8, 12),
                          child: Row(
                            spacing: 8,
                            children: [
                              for (final type in ArtType.values)
                                ArtButton(
                                  label: type.name,
                                  accent: accent,
                                  selected: type == _type,
                                  onPressed: () => setState(() => _type = type),
                                ),
                            ],
                          ),
                        ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  Widget _canvas() {
    double v(ArtType type, int index) => _values[type]![index];

    return GenerativeArtCanvas(
      artType: _type,
      paused: _paused!,
      particleSpeed: v(ArtType.particles, 0),
      particleSize: v(ArtType.particles, 1),
      particleHue: v(ArtType.particles, 2),
      waveSpeed: v(ArtType.waves, 0),
      waveAmplitude: v(ArtType.waves, 1),
      waveFrequency: v(ArtType.waves, 2),
      waveHue: v(ArtType.waves, 3),
      fractalDepth: v(ArtType.fractals, 0),
      fractalRotationSpeed: v(ArtType.fractals, 1),
      fractalScale: v(ArtType.fractals, 2),
      fractalHue: v(ArtType.fractals, 3),
      noiseScale: v(ArtType.noise, 0),
      noiseSpeed: v(ArtType.noise, 1),
      noiseFlowStrength: v(ArtType.noise, 2),
      noiseHue: v(ArtType.noise, 3),
      spiralRotationSpeed: v(ArtType.spirals, 0),
      spiralCount: v(ArtType.spirals, 1),
      spiralRadius: v(ArtType.spirals, 2),
      spiralHue: v(ArtType.spirals, 3),
      frameSpeed: v(ArtType.frame, 0),
      frameFlowIntensity: v(ArtType.frame, 1),
      frameParticleCount: v(ArtType.frame, 2),
      frameHue: v(ArtType.frame, 3),
      flowSpeed: v(ArtType.flow, 0),
      flowParticleDensity: v(ArtType.flow, 1),
      flowTrailLength: v(ArtType.flow, 2),
      flowHue: v(ArtType.flow, 3),
      galaxyRotationSpeed: v(ArtType.galaxy, 0),
      galaxyStarDensity: v(ArtType.galaxy, 1),
      galaxyCoreGlow: v(ArtType.galaxy, 2),
      galaxyHue: v(ArtType.galaxy, 3),
    );
  }
}

/// Left column: the mark and the numbered list of works
class _Rail extends StatelessWidget {
  final ArtType selected;
  final Color accent;
  final ValueChanged<ArtType> onSelect;

  const _Rail({
    required this.selected,
    required this.accent,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 232,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 16, 12, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const AadMark(color: ArtTheme.text),
            const SizedBox(height: 32),
            Text('d_art', style: ArtTheme.title(44)),
            Text('generative instrument', style: ArtTheme.mono()),
            const SizedBox(height: 28),
            for (final type in ArtType.values)
              Semantics(
                selected: type == selected,
                button: true,
                child: InkWell(
                  onTap: () => onSelect(type),
                  borderRadius: BorderRadius.circular(8),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 9),
                    child: Row(
                      spacing: 12,
                      children: [
                        Text(
                          '${type.index + 1}'.padLeft(2, '0'),
                          style: ArtTheme.mono(
                            color: type == selected ? accent : ArtTheme.faint,
                          ),
                        ),
                        AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: type == selected ? 24 : 0,
                          height: 2,
                          color: accent,
                        ),
                        Expanded(
                          child: Text(
                            type.name,
                            overflow: TextOverflow.ellipsis,
                            style: ArtTheme.title(
                              18,
                              color: type == selected
                                  ? ArtTheme.text
                                  : ArtTheme.faint,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            const SizedBox(height: 32),
            Text(
              '← →  switch\nspace  pause\nR  shuffle\nH  hide interface',
              style: ArtTheme.mono(size: 12),
            ),
          ],
        ),
      ),
    );
  }
}

/// The piece itself, with its caption and the transport buttons
class _Stage extends StatelessWidget {
  final ArtType type;
  final Color accent;
  final bool paused;
  final bool zen;
  final bool showCaption;
  final VoidCallback onPause;
  final VoidCallback onShuffle;
  final VoidCallback onZen;
  final Widget canvas;

  const _Stage({
    required this.type,
    required this.accent,
    required this.paused,
    required this.zen,
    required this.showCaption,
    required this.onPause,
    required this.onShuffle,
    required this.onZen,
    required this.canvas,
  });

  @override
  Widget build(BuildContext context) {
    final narrow = MediaQuery.sizeOf(context).width < 600;

    Widget button(IconData icon, String tooltip, VoidCallback onPressed) =>
        IconButton(
          tooltip: tooltip,
          onPressed: onPressed,
          style: IconButton.styleFrom(
            backgroundColor: Colors.black.withValues(alpha: 0.55),
            foregroundColor: ArtTheme.text,
            side: const BorderSide(color: ArtTheme.line),
          ),
          icon: Icon(icon, size: 20),
        );

    return ClipRRect(
      borderRadius: BorderRadius.circular(zen ? 0 : 20),
      child: DecoratedBox(
        decoration: const BoxDecoration(color: Colors.black),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Painters may draw past their bounds
            ClipRect(child: canvas),
            // With the panel open on a phone it would sit on the piece
            if (showCaption)
              Positioned(
                left: 20,
                right: 20,
                bottom: 18,
                child: IgnorePointer(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${type.index + 1}'.padLeft(2, '0'),
                        style: ArtTheme.mono(color: accent),
                      ),
                      Text(type.name, style: ArtTheme.title(narrow ? 28 : 40)),
                      Text(
                        artWorks[type]!.about,
                        style: ArtTheme.mono(
                          color: ArtTheme.text.withValues(alpha: 0.7),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            Positioned(
              top: 12,
              right: 12,
              child: Row(
                spacing: 6,
                children: [
                  button(
                    paused ? Icons.play_arrow : Icons.pause,
                    paused ? 'Play' : 'Pause',
                    onPause,
                  ),
                  button(Icons.shuffle, 'Shuffle parameters', onShuffle),
                  button(
                    zen ? Icons.fullscreen_exit : Icons.fullscreen,
                    zen ? 'Show interface' : 'Hide interface',
                    onZen,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

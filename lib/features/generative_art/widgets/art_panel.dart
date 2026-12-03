import 'package:flutter/material.dart';
import 'package:aad/features/generative_art/models/art_type.dart';
import 'package:aad/features/generative_art/widgets/art_theme.dart';

/// One adjustable value of a work
class ArtParam {
  final String label;
  final double min;
  final double max;
  final double initial;

  /// Shown in degrees instead of as a multiplier
  final bool isHue;

  const ArtParam(this.label, this.min, this.max, {this.initial = 1})
    : isHue = false;

  const ArtParam.hue()
    : label = 'Hue',
      min = 0,
      max = 360,
      initial = 0,
      isHue = true;

  String format(double value) =>
      isHue ? '${value.toStringAsFixed(0)}°' : '${value.toStringAsFixed(2)}×';
}

/// A work: what it is and what can be changed. The hue is always last.
class ArtWork {
  final String about;

  /// Accent used while the hue is untouched
  final double baseHue;
  final List<ArtParam> params;

  const ArtWork(this.about, this.baseHue, this.params);
}

const Map<ArtType, ArtWork> artWorks = {
  ArtType.frame: ArtWork('Layered waves inside a gallery frame', 200, [
    ArtParam('Speed', 0.1, 3),
    ArtParam('Flow intensity', 0.5, 2),
    ArtParam('Particle count', 0.5, 2),
    ArtParam.hue(),
  ]),
  ArtType.waves: ArtWork('Interfering sine fields', 200, [
    ArtParam('Speed', 0.1, 3),
    ArtParam('Amplitude', 0.5, 2),
    ArtParam('Frequency', 0.5, 3),
    ArtParam.hue(),
  ]),
  ArtType.fractals: ArtWork('Branching trees, recursion by recursion', 280, [
    ArtParam('Depth', 0.5, 2),
    ArtParam('Rotation speed', 0.1, 3),
    ArtParam('Scale', 0.5, 2),
    ArtParam.hue(),
  ]),
  ArtType.noise: ArtWork('A grid steered by noise', 180, [
    ArtParam('Scale', 0.5, 3),
    ArtParam('Speed', 0.1, 3),
    ArtParam('Flow strength', 0.5, 2),
    ArtParam.hue(),
  ]),
  ArtType.flow: ArtWork('Particles riding a curl field', 38, [
    ArtParam('Speed', 0.1, 3),
    ArtParam('Particle density', 0.5, 2),
    ArtParam('Trail length', 0.3, 2),
    ArtParam.hue(),
  ]),
  ArtType.spirals: ArtWork('Counter-turning spiral arms', 300, [
    ArtParam('Rotation speed', 0.1, 3),
    ArtParam('Spiral count', 0.5, 2),
    ArtParam('Radius', 0.5, 2),
    ArtParam.hue(),
  ]),
  ArtType.particles: ArtWork('A drifting, connected swarm', 190, [
    ArtParam('Speed', 0.1, 3),
    ArtParam('Particle size', 0.5, 3),
    ArtParam.hue(),
  ]),
  ArtType.galaxy: ArtWork('Stars wound around a glowing core', 260, [
    ArtParam('Rotation speed', 0.1, 3),
    ArtParam('Star density', 0.5, 2.5),
    ArtParam('Core glow', 0.5, 2.5),
    ArtParam.hue(),
  ]),
};

/// Outlined pill; tinted with the accent when selected
class ArtButton extends StatelessWidget {
  final String label;
  final Color accent;
  final bool selected;
  final VoidCallback onPressed;

  const ArtButton({
    super.key,
    required this.label,
    required this.accent,
    required this.onPressed,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: accent,
          backgroundColor: selected ? accent.withValues(alpha: 0.16) : null,
          side: BorderSide(color: selected ? accent : ArtTheme.line),
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        ),
        child: Text(label, style: ArtTheme.mono(color: ArtTheme.text)),
      ),
    );
  }
}

/// The sliders of the work on stage
class ArtPanel extends StatelessWidget {
  final ArtWork work;
  final List<double> values;
  final Color accent;
  final void Function(int index, double value) onChanged;
  final VoidCallback onShuffle;
  final VoidCallback onReset;

  const ArtPanel({
    super.key,
    required this.work,
    required this.values,
    required this.accent,
    required this.onChanged,
    required this.onShuffle,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 20, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('parameters', style: ArtTheme.mono()),
          const SizedBox(height: 12),
          for (final (i, param) in work.params.indexed)
            Container(
              padding: const EdgeInsets.only(top: 12),
              decoration: const BoxDecoration(
                border: Border(top: BorderSide(color: ArtTheme.line)),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(param.label, style: ArtTheme.title(16)),
                      ),
                      Text(
                        param.format(values[i]),
                        style: ArtTheme.mono(color: accent),
                      ),
                    ],
                  ),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      trackHeight: 2,
                      activeTrackColor: accent,
                      inactiveTrackColor: ArtTheme.line,
                      thumbColor: accent,
                      overlayColor: accent.withValues(alpha: 0.16),
                      thumbShape: const RoundSliderThumbShape(
                        enabledThumbRadius: 7,
                      ),
                    ),
                    child: Slider(
                      value: values[i],
                      min: param.min,
                      max: param.max,
                      semanticFormatterCallback: (value) =>
                          '${param.label} ${param.format(value)}',
                      onChanged: (value) => onChanged(i, value),
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ArtButton(label: 'Shuffle', accent: accent, onPressed: onShuffle),
              ArtButton(label: 'Reset', accent: accent, onPressed: onReset),
            ],
          ),
        ],
      ),
    );
  }
}

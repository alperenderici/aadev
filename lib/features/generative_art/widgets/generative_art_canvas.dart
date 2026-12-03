import 'dart:math';
import 'package:flutter/material.dart';
import 'package:aad/features/generative_art/models/art_type.dart';
import 'package:aad/features/generative_art/painters/particles_painter.dart';
import 'package:aad/features/generative_art/painters/waves_painter.dart';
import 'package:aad/features/generative_art/painters/fractals_painter.dart';
import 'package:aad/features/generative_art/painters/noise_painter.dart';
import 'package:aad/features/generative_art/painters/spirals_painter.dart';
import 'package:aad/features/generative_art/painters/frame_painter.dart';
import 'package:aad/features/generative_art/painters/flow_painter.dart';
import 'package:aad/features/generative_art/painters/galaxy_painter.dart';

/// Generative Art Canvas Widget
class GenerativeArtCanvas extends StatefulWidget {
  final ArtType artType;

  /// Holds the current moment of the piece
  final bool paused;

  // Particle controls
  final double particleSpeed;
  final double particleHue;
  final double particleSize;

  // Waves controls
  final double waveSpeed;
  final double waveAmplitude;
  final double waveFrequency;
  final double waveHue;

  // Fractals controls
  final double fractalDepth;
  final double fractalRotationSpeed;
  final double fractalScale;
  final double fractalHue;

  // Noise controls
  final double noiseScale;
  final double noiseSpeed;
  final double noiseFlowStrength;
  final double noiseHue;

  // Spirals controls
  final double spiralRotationSpeed;
  final double spiralCount;
  final double spiralRadius;
  final double spiralHue;

  // Frame controls
  final double frameSpeed;
  final double frameFlowIntensity;
  final double frameParticleCount;
  final double frameHue;

  // Flow controls
  final double flowSpeed;
  final double flowParticleDensity;
  final double flowTrailLength;
  final double flowHue;

  // Galaxy controls
  final double galaxyRotationSpeed;
  final double galaxyStarDensity;
  final double galaxyCoreGlow;
  final double galaxyHue;

  const GenerativeArtCanvas({
    super.key,
    required this.artType,
    this.paused = false,
    this.particleSpeed = 1.0,
    this.particleHue = 0.0,
    this.particleSize = 1.0,
    this.waveSpeed = 1.0,
    this.waveAmplitude = 1.0,
    this.waveFrequency = 1.0,
    this.waveHue = 0.0,
    this.fractalDepth = 1.0,
    this.fractalRotationSpeed = 1.0,
    this.fractalScale = 1.0,
    this.fractalHue = 0.0,
    this.noiseScale = 1.0,
    this.noiseSpeed = 1.0,
    this.noiseFlowStrength = 1.0,
    this.noiseHue = 0.0,
    this.spiralRotationSpeed = 1.0,
    this.spiralCount = 1.0,
    this.spiralRadius = 1.0,
    this.spiralHue = 0.0,
    this.frameSpeed = 1.0,
    this.frameFlowIntensity = 1.0,
    this.frameParticleCount = 1.0,
    this.frameHue = 0.0,
    this.flowSpeed = 1.0,
    this.flowParticleDensity = 1.0,
    this.flowTrailLength = 1.0,
    this.flowHue = 0.0,
    this.galaxyRotationSpeed = 1.0,
    this.galaxyStarDensity = 1.0,
    this.galaxyCoreGlow = 1.0,
    this.galaxyHue = 0.0,
  });

  @override
  State<GenerativeArtCanvas> createState() => _GenerativeArtCanvasState();
}

class _GenerativeArtCanvasState extends State<GenerativeArtCanvas>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final Random _random = Random();

  /// Kept between frames: the particles live inside the painter
  ParticlesPainter? _particles;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    );
    if (!widget.paused) _controller.repeat();
  }

  @override
  void didUpdateWidget(GenerativeArtCanvas oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.paused == oldWidget.paused) return;
    widget.paused ? _controller.stop() : _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 800),
      child: Container(
        key: ValueKey(widget.artType),
        color: Colors.black,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return CustomPaint(painter: _getPainter(), size: Size.infinite);
          },
        ),
      ),
    );
  }

  CustomPainter _getPainter() {
    switch (widget.artType) {
      case ArtType.particles:
        final current = _particles;
        if (current != null &&
            current.speed == widget.particleSpeed &&
            current.hue == widget.particleHue &&
            current.particleSize == widget.particleSize) {
          return current;
        }
        return _particles = ParticlesPainter(
          animation: _controller,
          random: _random,
          speed: widget.particleSpeed,
          hue: widget.particleHue,
          particleSize: widget.particleSize,
        );
      case ArtType.waves:
        return WavesPainter(
          animation: _controller,
          random: _random,
          speed: widget.waveSpeed,
          amplitude: widget.waveAmplitude,
          frequency: widget.waveFrequency,
          hue: widget.waveHue,
        );
      case ArtType.fractals:
        return FractalsPainter(
          animation: _controller,
          random: _random,
          depth: widget.fractalDepth,
          rotationSpeed: widget.fractalRotationSpeed,
          scale: widget.fractalScale,
          hue: widget.fractalHue,
        );
      case ArtType.noise:
        return NoisePainter(
          animation: _controller,
          random: _random,
          noiseScale: widget.noiseScale,
          speed: widget.noiseSpeed,
          flowStrength: widget.noiseFlowStrength,
          hue: widget.noiseHue,
        );
      case ArtType.flow:
        return FlowPainter(
          animation: _controller,
          random: _random,
          flowSpeed: widget.flowSpeed,
          particleDensity: widget.flowParticleDensity,
          trailLength: widget.flowTrailLength,
          hue: widget.flowHue,
        );
      case ArtType.spirals:
        return SpiralsPainter(
          animation: _controller,
          random: _random,
          rotationSpeed: widget.spiralRotationSpeed,
          spiralCount: widget.spiralCount,
          radius: widget.spiralRadius,
          hue: widget.spiralHue,
        );
      case ArtType.frame:
        return FramePainter(
          animation: _controller,
          random: _random,
          speed: widget.frameSpeed,
          flowIntensity: widget.frameFlowIntensity,
          particleCount: widget.frameParticleCount,
          hue: widget.frameHue,
        );
      case ArtType.galaxy:
        return GalaxyPainter(
          animation: _controller,
          random: _random,
          rotationSpeed: widget.galaxyRotationSpeed,
          starDensity: widget.galaxyStarDensity,
          coreGlow: widget.galaxyCoreGlow,
          hue: widget.galaxyHue,
        );
    }
  }
}

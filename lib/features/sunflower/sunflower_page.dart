// Copyright 2019 the Dart project authors. All rights reserved.
// Use of this source code is governed by a BSD-style license
// that can be found in the LICENSE file.

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

const int maxSeeds = 250;

void main() {
  runApp(const SunflowerPage());
}

class SunflowerPage extends StatefulWidget {
  const SunflowerPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _SunflowerPageState();
  }
}

class _SunflowerPageState extends State<SunflowerPage> {
  int seeds = maxSeeds ~/ 2;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sunflower')),
      body: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(child: SunflowerWidget(seeds)),
            const SizedBox(height: 20),
            Text('Showing ${seeds.round()} seeds'),
            SizedBox(
              width: 300,
              child: Slider(
                min: 1,
                max: maxSeeds.toDouble(),
                value: seeds.toDouble(),
                onChanged: (val) {
                  setState(() => seeds = val.round());
                },
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class SunflowerWidget extends StatelessWidget {
  const SunflowerWidget(this.seeds, {super.key});

  static const double tau = math.pi * 2;
  static const double scaleFactor = 1 / 40;
  static const size = 600.0;
  static final double phi = (math.sqrt(5) + 1) / 2;
  static final rng = math.Random();

  final int seeds;

  @override
  Widget build(BuildContext context) {
    final seedWidgets = <Widget>[];

    for (var i = 0; i < seeds; i++) {
      final double theta = i * tau / phi;
      final double r = math.sqrt(i) * scaleFactor;

      seedWidgets.add(
        AnimatedAlign(
          key: ValueKey(i),
          duration: Duration(milliseconds: rng.nextInt(500) + 250),
          curve: Curves.easeInOut,
          alignment: Alignment(r * math.cos(theta), -1 * r * math.sin(theta)),
          child: const Dot(lit: true),
        ),
      );
    }

    for (int j = seeds; j < maxSeeds; j++) {
      final double x = math.cos(tau * j / (maxSeeds - 1)) * 0.9;
      final double y = math.sin(tau * j / (maxSeeds - 1)) * 0.9;

      seedWidgets.add(
        AnimatedAlign(
          key: ValueKey(j),
          duration: Duration(milliseconds: rng.nextInt(500) + 250),
          curve: Curves.easeInOut,
          alignment: Alignment(x, y),
          child: const Dot(lit: false),
        ),
      );
    }

    return FittedBox(
      fit: BoxFit.contain,
      child: SizedBox(
        height: size,
        width: size,
        child: Stack(children: seedWidgets),
      ),
    );
  }
}

class Dot extends StatelessWidget {
  const Dot({required this.lit, super.key});

  static const size = 5.0;
  static const radius = 3.0;

  final bool lit;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: lit ? Colors.orange : Colors.grey.shade700,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: const SizedBox(height: size, width: size),
    );
  }
}

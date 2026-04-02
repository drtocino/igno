import 'dart:ui';
import 'package:flutter/material.dart';

final class GameCardWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final String imagePath;
  final bool blocked; // new property
  const GameCardWidget({
    super.key,
    required this.title,
    required this.subtitle,
    this.onTap,
    this.imagePath = 'lib/assets/images/impostor.png',
    this.blocked = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const double radius = 8.0;
    return Stack(
      children: [
        InkWell(
          onTap: blocked ? null : onTap,
          child: Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius), side: BorderSide(color: theme.colorScheme.onSurface, width: 2)),
            clipBehavior: Clip.hardEdge,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ShaderMask(
                  shaderCallback: (r) {
                    return LinearGradient(
                      begin: Alignment.center,
                      end: Alignment.bottomCenter,
                      colors: [Colors.black, Colors.black, Colors.transparent],
                    ).createShader(r);
                  },
                  blendMode: BlendMode.dstIn,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(radius),
                    ),
                    child: Image.asset(imagePath),
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(8),
                  child: Column(
                    children: [
                      Text(title, style: theme.textTheme.headlineSmall, textAlign: TextAlign.center),
                      const SizedBox(height: 4),
                      Text(subtitle, style: theme.textTheme.bodyMedium, textAlign: TextAlign.center),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
        if (blocked)
          Positioned.fill(
            child: AbsorbPointer(
              absorbing: true,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(radius),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 2.0, sigmaY: 2.0),
                  child: Container(
                    color: Colors.black.withOpacity(0.40),
                    alignment: Alignment.center,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.lock, color: Colors.white70, size: 28),
                        const SizedBox(height: 8),
                        Text(
                          'Blocked',
                          style: theme.textTheme.bodyMedium?.copyWith(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

}
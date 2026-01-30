import 'package:flutter/material.dart';

final class GameCardWidget extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final String imagePath;
  const GameCardWidget({super.key, required this.title, required this.subtitle, this.onTap, this.imagePath = 'lib/assets/images/impostor.png'});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      // width: 160,
      child: Card(
        clipBehavior: Clip.hardEdge,
        child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ShaderMask(
                shaderCallback: (r) {
                  return LinearGradient(
                    begin: Alignment.center,
                    end: Alignment.bottomCenter,
                    colors: [Colors.black, Colors.black,Colors.transparent],
                  ).createShader(r);
                },
                blendMode: BlendMode.dstIn,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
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
    );
  }

}
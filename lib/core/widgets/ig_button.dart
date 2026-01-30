import 'package:flutter/material.dart';

final class IgButton extends StatelessWidget {
  final String text;
  final VoidCallback action;

  const IgButton({super.key, required this.text, required this.action});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: action,
      child: Text(text),
    );
  }

}
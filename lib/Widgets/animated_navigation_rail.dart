import 'package:flutter/material.dart';

class AnimatedNavigationRail extends StatefulWidget {
  final String text;
  final double textSize;
  final Color textColor;

  const AnimatedNavigationRail({
    super.key,
    required this.text,
    required this.textSize,
    required this.textColor,
  });

  @override
  State<AnimatedNavigationRail> createState() => _AnimatedNavigationRailState();
}

class _AnimatedNavigationRailState extends State<AnimatedNavigationRail> {
  @override
  Widget build(BuildContext context) {
    return AnimatedDefaultTextStyle(
      duration: Duration(milliseconds: 400),
      style: TextStyle(
        fontSize: widget.textSize , 
        color: widget.textColor,
      ),
      child: Text(widget.text),
    );
  }
}

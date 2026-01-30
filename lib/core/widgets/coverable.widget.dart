// dart
import 'package:flutter/material.dart';

class Coverable extends StatefulWidget {
  final Widget child; // the content that will be revealed when swiping up
  final Widget cover; // the widget that sits on top and is draggable
  final double revealHeight; // how much of the content is revealed at max drag (logical pixels)
  final Duration snapDuration;
  final Curve snapCurve;
  final double minFlingVelocity; // optional: if released with enough velocity, you can customize behavior later

  const Coverable({
    Key? key,
    required this.child,
    required this.cover,
    this.revealHeight = 200.0,
    this.snapDuration = const Duration(milliseconds: 300),
    this.snapCurve = Curves.easeOut,
    this.minFlingVelocity = 700.0,
  }) : super(key: key);

  @override
  _CoverableState createState() => _CoverableState();
}

class _CoverableState extends State<Coverable> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  double _offset = 0.0; // 0 = fully down (cover fully hiding content), negative = dragged up
  Animation<double>? _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDragUpdate(DragUpdateDetails details) {
    // details.delta.dy > 0 when dragging down, < 0 when dragging up
    setState(() {
      _offset = (_offset + details.delta.dy).clamp(-widget.revealHeight, 0.0);
    });
  }

  void _onDragEnd(DragEndDetails details) {
    // always snap back to 0 when released
    _animateTo(0.0);
  }

  void _animateTo(double to) {
    _controller.stop();
    _controller.reset();
    _controller.duration = widget.snapDuration;
    _animation = Tween<double>(begin: _offset, end: to).animate(CurvedAnimation(parent: _controller, curve: widget.snapCurve))
      ..addListener(() {
        setState(() {
          _offset = _animation!.value;
        });
      });
    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      // cover is positioned to fill horizontally and starts at zero offset (covering all).
      // when _offset is negative we translate up to reveal the content.
      return Stack(
        clipBehavior: Clip.none,
        children: [
          // content (beneath)
          widget.child,

          // cover (above). We wrap in a GestureDetector to drag it.
          // Use Positioned.fill so it takes the whole area; Transform.translate moves it vertically.
          Positioned.fill(
            child: Transform.translate(
              offset: Offset(0, _offset),
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onVerticalDragUpdate: _onDragUpdate,
                onVerticalDragEnd: _onDragEnd,
                child: widget.cover,
              ),
            ),
          ),
        ],
      );
    });
  }
}
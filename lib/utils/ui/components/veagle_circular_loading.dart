import 'package:flutter/material.dart';

class VeagleCircularLoading extends StatelessWidget {
  const VeagleCircularLoading({
    super.key,
    this.color = Colors.white,
    this.size
  });

  final Color color;
  final double? size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size,
      width: size,
      child: Center(
        child: CircularProgressIndicator(
          color: color,
        ),
      ),
    );
  }
}

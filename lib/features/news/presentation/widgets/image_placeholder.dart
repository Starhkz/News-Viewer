import 'package:flutter/material.dart';

class ImagePlaceholder extends StatelessWidget {
  final double size;
  const ImagePlaceholder({super.key, this.size = 30});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.grey.shade300, Colors.grey.shade400],
        ),
      ),
      child: Center(
        child: Icon(Icons.newspaper, color: Colors.grey.shade600, size: size),
      ),
    );
  }
}

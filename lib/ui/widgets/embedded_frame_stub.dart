import 'package:flutter/material.dart';

class EmbeddedFrame extends StatelessWidget {
  const EmbeddedFrame({
    required this.src,
    required this.title,
    required this.height,
    super.key,
  });

  final String src;
  final String title;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: Center(child: Text('$title is available on the web.')),
    );
  }
}

import 'dart:ui_web' as ui_web;

import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;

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

  static final _viewTypes = <String, String>{};

  String _viewType() => _viewTypes.putIfAbsent(src, () {
    final viewType = 'abm-embedded-frame-${_viewTypes.length}';
    ui_web.platformViewRegistry.registerViewFactory(viewType, (viewId) {
      return web.HTMLIFrameElement()
        ..src = src
        ..title = title
        ..setAttribute('loading', 'lazy')
        ..setAttribute('referrerpolicy', 'strict-origin-when-cross-origin')
        ..setAttribute('allow', 'encrypted-media; fullscreen')
        ..style.border = '0'
        ..style.display = 'block'
        ..style.width = '100%'
        ..style.height = '100%';
    });
    return viewType;
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: HtmlElementView(viewType: _viewType()),
    );
  }
}

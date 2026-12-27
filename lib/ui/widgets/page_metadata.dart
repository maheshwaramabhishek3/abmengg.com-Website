import 'package:flutter/material.dart';

import 'page_metadata_platform_stub.dart'
    if (dart.library.html) 'page_metadata_platform_web.dart'
    as platform;

class PageMetadata extends StatefulWidget {
  const PageMetadata({
    required this.title,
    required this.description,
    required this.routePath,
    required this.imageUrl,
    required this.child,
    super.key,
  });

  final String title;
  final String description;
  final String routePath;
  final String imageUrl;
  final Widget child;

  @override
  State<PageMetadata> createState() => _PageMetadataState();
}

class _PageMetadataState extends State<PageMetadata> {
  @override
  void initState() {
    super.initState();
    _updateMetadata();
  }

  @override
  void didUpdateWidget(covariant PageMetadata oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.title != widget.title ||
        oldWidget.description != widget.description ||
        oldWidget.routePath != widget.routePath ||
        oldWidget.imageUrl != widget.imageUrl) {
      _updateMetadata();
    }
  }

  void _updateMetadata() {
    platform.updatePageMetadata(
      title: widget.title,
      description: widget.description,
      routePath: widget.routePath,
      imageUrl: widget.imageUrl,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Title(
      title: widget.title,
      color: Theme.of(context).colorScheme.primary,
      child: widget.child,
    );
  }
}

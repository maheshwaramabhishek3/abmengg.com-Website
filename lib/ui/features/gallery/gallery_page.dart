import 'dart:math' show min;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../widgets/site_footer.dart';
import 'gallery_data.dart';

class GalleryPage extends StatefulWidget {
  const GalleryPage({super.key});

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  static const _mobileImagePageSize = 4;
  static const _desktopImagePageSize = 12;

  late final Future<List<GalleryCategory>> _categories =
      loadGalleryCategories();
  bool? _isMobile;
  final _visibleImageCounts = <String, int>{};

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final isMobile = MediaQuery.sizeOf(context).width < 600;
    if (_isMobile != isMobile) {
      _isMobile = isMobile;
      _visibleImageCounts.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<GalleryCategory>>(
      future: _categories,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Text('Could not load the gallery: ${snapshot.error}'),
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final categories = snapshot.requireData;
        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
                child: Text(
                  'Project Gallery',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
            ),
            for (final category in categories) ..._categorySlivers(category),
            const SliverToBoxAdapter(child: SizedBox(height: 28)),
            const SliverToBoxAdapter(child: SiteFooter()),
          ],
        );
      },
    );
  }

  List<Widget> _categorySlivers(GalleryCategory category) {
    final pageSize = _isMobile == true
        ? _mobileImagePageSize
        : _desktopImagePageSize;
    final visibleCount = min(
      _visibleImageCounts[category.name] ?? pageSize,
      category.images.length,
    );
    return [
      SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 12),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  category.name,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              TextButton.icon(
                onPressed: () => _openUrl(category.instagramUrl),
                icon: const Icon(Icons.camera_alt_outlined),
                label: const Text('Instagram'),
              ),
            ],
          ),
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        sliver: SliverLayoutBuilder(
          builder: (context, constraints) {
            final columns = (constraints.crossAxisExtent / 240).floor().clamp(
              1,
              5,
            );
            return SliverGrid.builder(
              itemCount: visibleCount,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 4 / 3,
              ),
              itemBuilder: (context, index) => _GalleryTile(
                category: category,
                index: index,
                onTap: () => _showPhotoViewer(category, index),
              ),
            );
          },
        ),
      ),
      if (visibleCount < category.images.length)
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(top: 16),
            child: Center(
              child: OutlinedButton.icon(
                key: ValueKey('load-more-${category.name}'),
                onPressed: () {
                  setState(() {
                    _visibleImageCounts[category.name] = min(
                      visibleCount + pageSize,
                      category.images.length,
                    );
                  });
                },
                icon: const Icon(Icons.expand_more),
                label: const Text('Load more photos'),
              ),
            ),
          ),
        ),
      const SliverToBoxAdapter(child: SizedBox(height: 24)),
    ];
  }

  Future<void> _showPhotoViewer(GalleryCategory category, int initialIndex) {
    return showDialog<void>(
      context: context,
      builder: (context) =>
          _PhotoViewer(category: category, initialIndex: initialIndex),
    );
  }

  Future<void> _openUrl(String value) async {
    final launched = await launchUrl(
      Uri.parse(value),
      mode: LaunchMode.externalApplication,
    );
    if (!launched && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open the Instagram page.')),
      );
    }
  }
}

class _GalleryTile extends StatelessWidget {
  const _GalleryTile({
    required this.category,
    required this.index,
    required this.onTap,
  });

  final GalleryCategory category;
  final int index;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final photo = category.images[index];
    return Tooltip(
      message: 'View ${photo.alt}',
      child: InkWell(
        key: ValueKey('gallery-photo-${photo.originalPath}'),
        onTap: onTap,
        child: Semantics(
          button: true,
          label: 'View ${photo.alt}',
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              photo.thumbnailPath,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => const ColoredBox(
                color: Color(0xFF172A3D),
                child: Center(child: Icon(Icons.broken_image_outlined)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PhotoViewer extends StatefulWidget {
  const _PhotoViewer({required this.category, required this.initialIndex});

  final GalleryCategory category;
  final int initialIndex;

  @override
  State<_PhotoViewer> createState() => _PhotoViewerState();
}

class _PhotoViewerState extends State<_PhotoViewer> {
  late int _index = widget.initialIndex;

  void _move(int amount) {
    setState(() {
      _index = (_index + amount) % widget.category.images.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final photo = widget.category.images[_index];
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.arrowLeft): () => _move(-1),
        const SingleActivator(LogicalKeyboardKey.arrowRight): () => _move(1),
        const SingleActivator(LogicalKeyboardKey.escape): Navigator.of(context)
            .pop,
      },
      child: Focus(
        autofocus: true,
        child: Dialog.fullscreen(
          child: Stack(
            children: [
              Positioned.fill(
                child: InteractiveViewer(
                  child: Image.asset(
                    photo.originalPath,
                    key: ValueKey(photo.originalPath),
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => Center(
                      child: Text('Could not load the original image: $error'),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: IconButton.filledTonal(
                  tooltip: 'Close image viewer',
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.close),
                ),
              ),
              Positioned(
                left: 12,
                top: 0,
                bottom: 0,
                child: Center(
                  child: IconButton.filledTonal(
                    tooltip: 'Previous image',
                    onPressed: () => _move(-1),
                    icon: const Icon(Icons.chevron_left),
                  ),
                ),
              ),
              Positioned(
                right: 12,
                top: 0,
                bottom: 0,
                child: Center(
                  child: IconButton.filledTonal(
                    tooltip: 'Next image',
                    onPressed: () => _move(1),
                    icon: const Icon(Icons.chevron_right),
                  ),
                ),
              ),
              Positioned(
                bottom: 16,
                left: 0,
                right: 0,
                child: IgnorePointer(
                  child: Text(
                    '${photo.alt}  (${_index + 1}/${widget.category.images.length})',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

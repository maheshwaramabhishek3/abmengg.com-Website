import 'dart:math' show min;

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../widgets/embedded_frame.dart';
import '../../widgets/site_footer.dart';
import 'updates_data.dart';

class UpdatesPage extends StatefulWidget {
  const UpdatesPage({super.key});

  @override
  State<UpdatesPage> createState() => _UpdatesPageState();
}

class _UpdatesPageState extends State<UpdatesPage> {
  static const _mobileUpdatePageSize = 4;
  static const _desktopUpdatePageSize = 12;

  late final Future<List<SiteUpdate>> _updates = loadSiteUpdates();
  bool? _isMobile;
  int _visibleUpdateCount = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final isMobile = MediaQuery.sizeOf(context).width < 600;
    if (_isMobile != isMobile) {
      _isMobile = isMobile;
      _visibleUpdateCount = isMobile
          ? _mobileUpdatePageSize
          : _desktopUpdatePageSize;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<SiteUpdate>>(
      future: _updates,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Center(
            child: Text('Could not load updates: ${snapshot.error}'),
          );
        }
        if (!snapshot.hasData) {
          return const Center(child: CircularProgressIndicator());
        }
        final updates = snapshot.requireData;
        final visibleCount = min(_visibleUpdateCount, updates.length);
        final pageSize = _isMobile == true
            ? _mobileUpdatePageSize
            : _desktopUpdatePageSize;
        return CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 28, 24, 20),
                child: Text(
                  'Latest Updates',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.symmetric(
                horizontal: _isMobile == true ? 12 : 24,
              ),
              sliver: SliverLayoutBuilder(
                builder: (context, constraints) {
                  final columns = (constraints.crossAxisExtent / 320)
                      .floor()
                      .clamp(1, 4);
                  final cardWidth =
                      (constraints.crossAxisExtent - (columns - 1) * 16) /
                      columns;
                  return SliverGrid.builder(
                    itemCount: visibleCount,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: cardWidth > 450 ? 0.9 : 0.65,
                    ),
                    itemBuilder: (context, index) => _UpdateCard(
                      key: ValueKey('update-card-$index'),
                      update: updates[index],
                    ),
                  );
                },
              ),
            ),
            if (visibleCount < updates.length)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
                  child: Center(
                    child: OutlinedButton.icon(
                      key: const ValueKey('load-more-updates'),
                      onPressed: () {
                        setState(() {
                          _visibleUpdateCount = min(
                            visibleCount + pageSize,
                            updates.length,
                          );
                        });
                      },
                      icon: const Icon(Icons.expand_more),
                      label: const Text('Load more updates'),
                    ),
                  ),
                ),
              ),
            const SliverToBoxAdapter(child: SizedBox(height: 28)),
            const SliverToBoxAdapter(child: SiteFooter()),
          ],
        );
      },
    );
  }
}

class _UpdateCard extends StatelessWidget {
  const _UpdateCard({required this.update, super.key});

  final SiteUpdate update;

  @override
  Widget build(BuildContext context) {
    final date = DateTime.parse(update.date);
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.camera_alt_outlined,
                      color: Color(0xFF72C9F8),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        update.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    IconButton(
                      tooltip: 'Open update on Instagram',
                      onPressed: () => _openUpdate(context, update.permalink),
                      icon: const Icon(Icons.open_in_new),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  '${_monthNames[date.month - 1]} ${date.day}, ${date.year}',
                  style: Theme.of(context).textTheme.bodyMedium
                      ?.copyWith(color: Colors.white70),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
          Expanded(
            child: EmbeddedFrame(
              src: _instagramEmbedUrl(update.permalink),
              title: '${update.title} from ${update.date}',
              height: 340,
            ),
          ),
        ],
      ),
    );
  }

  String _instagramEmbedUrl(String permalink) {
    final uri = Uri.parse(permalink);
    final segments = uri.pathSegments.where((part) => part.isNotEmpty).toList();
    return Uri.https(
      'www.instagram.com',
      '/${segments[0]}/${segments[1]}/embed',
    ).toString();
  }

  Future<void> _openUpdate(BuildContext context, String permalink) async {
    final launched = await launchUrl(
      Uri.parse(permalink),
      mode: LaunchMode.externalApplication,
    );
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open the Instagram update.')),
      );
    }
  }

  static const _monthNames = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];
}

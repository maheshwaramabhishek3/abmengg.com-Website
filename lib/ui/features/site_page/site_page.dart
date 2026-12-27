import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/link.dart';

import '../../../data/google_translate.dart';
import '../../../data/site_pages.dart';
import '../../widgets/page_metadata.dart';
import '../about/about_page.dart';
import '../career/career_page.dart';
import '../contact/contact_page.dart';
import '../gallery/gallery_page.dart';
import '../home/home_page.dart';
import '../milestones/milestones_page.dart';
import '../projects/projects_page.dart';
import '../services/services_page.dart';
import '../updates/updates_page.dart';

class SitePage extends StatelessWidget {
  const SitePage({required this.info, super.key});

  final SitePageInfo info;

  @override
  Widget build(BuildContext context) {
    final currentIndex = sitePages.indexWhere((page) => page.path == info.path);
    final pageTitle = info.path == '/'
        ? info.title
        : '${info.title} | Vishwakarma ABM Engineering Group';

    return PageMetadata(
      title: pageTitle,
      description: info.description,
      routePath: info.path,
      imageUrl: 'https://abmengg.com/assets/assets/home/elevation.jpg',
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyLeading: false,
          titleSpacing: 8,
          title: Tooltip(
            message: 'Go to Home',
            child: InkWell(
              borderRadius: BorderRadius.circular(24),
              onTap: () => context.go('/'),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: ClipOval(
                      child: Image.asset(
                        'assets/branding/abm-logo.png',
                        fit: BoxFit.contain,
                        semanticLabel: 'Vishwakarma ABM Engineering Group logo',
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      'ABM Engineering Group',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(fontSize: 16, fontWeight: FontWeight.w600),
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            MenuAnchor(
              menuChildren: [
                _translationMenuItem('en', 'English'),
                _translationMenuItem('te', 'Telugu'),
                _translationMenuItem('hi', 'Hindi'),
              ],
              builder: (context, controller, child) => IconButton(
                tooltip: 'Translate this page',
                onPressed: controller.isOpen
                    ? controller.close
                    : controller.open,
                icon: const Icon(Icons.translate),
              ),
            ),
            IconButton(
              tooltip: 'Contact us',
              onPressed: () => context.go('/contact'),
              icon: const Icon(Icons.phone_outlined),
            ),
            Builder(
              builder: (context) => IconButton(
                tooltip: 'Open navigation menu',
                onPressed: () => Scaffold.of(context).openEndDrawer(),
                icon: const Icon(Icons.menu),
              ),
            ),
          ],
        ),
        endDrawer: NavigationDrawer(
          selectedIndex: currentIndex < 0 ? 0 : currentIndex,
          onDestinationSelected: (index) {
            Navigator.of(context).pop();
            context.go(sitePages[index].path);
          },
          children: [
            const Padding(
              padding: EdgeInsets.fromLTRB(28, 16, 16, 12),
              child: Text(
                'Explore ABM',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            for (final page in sitePages)
              NavigationDrawerDestination(
                icon: Icon(_navigationIconFor(page.path)),
                label: Text(page.path == '/' ? 'Home' : page.title),
              ),
          ],
        ),
        body: switch (info.path) {
          '/' => const HomePage(),
          '/about' => const AboutPage(),
          '/services' => const ServicesPage(),
          '/projects' => const ProjectsPage(),
          '/milestones' => const MilestonesPage(),
          '/gallery' => const GalleryPage(),
          '/updates' => const UpdatesPage(),
          '/career' => const CareerPage(),
          '/contact' => const ContactPage(),
          _ => Center(
            child: Text(
              info.description,
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
        },
      ),
    );
  }

  IconData _navigationIconFor(String path) => switch (path) {
    '/' => Icons.home_outlined,
    '/about' => Icons.info_outline,
    '/services' => Icons.engineering,
    '/projects' => Icons.apartment_outlined,
    '/milestones' => Icons.flag_outlined,
    '/gallery' => Icons.photo_library_outlined,
    '/updates' => Icons.campaign_outlined,
    '/career' => Icons.work_outline,
    '/contact' => Icons.mail_outline,
    _ => Icons.help_outline,
  };

  Widget _translationMenuItem(String language, String label) {
    return Link(
      uri: googleTranslateUri(language, Uri.base),
      target: LinkTarget.blank,
      builder: (context, followLink) => TextButton(
        onPressed: followLink == null ? null : () => unawaited(followLink()),
        style: TextButton.styleFrom(
          alignment: Alignment.centerLeft,
          minimumSize: const Size(128, 48),
          padding: const EdgeInsets.symmetric(horizontal: 12),
        ),
        child: Text(label),
      ),
    );
  }
}

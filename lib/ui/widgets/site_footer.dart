import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/site_pages.dart';

class SiteFooter extends StatelessWidget {
  const SiteFooter({super.key});

  static final _socialLinks = [
    _FooterSocialLink(
      label: 'ABM Surveyors Instagram',
      icon: Icons.camera_alt_outlined,
      uri: Uri.parse('https://www.instagram.com/abm_surveyors/'),
    ),
    _FooterSocialLink(
      label: 'ABM Architects and Engineers Instagram',
      icon: Icons.camera_alt_outlined,
      uri: Uri.parse('https://www.instagram.com/abm_architects_and_engineers/'),
    ),
    _FooterSocialLink(
      label: 'ABM Education Instagram',
      icon: Icons.camera_alt_outlined,
      uri: Uri.parse('https://www.instagram.com/structural_engineering_india/'),
    ),
    _FooterSocialLink(
      label: 'WhatsApp catalogue',
      icon: Icons.chat_outlined,
      uri: Uri.parse('https://wa.me/c/918074395383'),
    ),
    _FooterSocialLink(
      label: 'LinkedIn',
      icon: Icons.work_outline,
      uri: Uri.parse('https://in.linkedin.com/company/abm-groups'),
    ),
    _FooterSocialLink(
      label: 'Facebook',
      icon: Icons.facebook,
      uri: Uri.parse('https://www.facebook.com/vishwakarmaabmgroups/'),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 32),
      decoration: const BoxDecoration(
        color: Color(0xE6000000),
        border: Border(top: BorderSide(color: Colors.white24)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Vishwakarma ABM Engineering Group',
                style: Theme.of(context).textTheme.titleLarge
                    ?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text('Reg. No.: UDYAM-TS-09-0106608'),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 4,
                children: [
                  TextButton.icon(
                    onPressed: () => _openExternal(
                      context,
                      Uri(
                        scheme: 'mailto',
                        path: 'vishwakarmaabmgroups@gmail.com',
                      ),
                      'email',
                    ),
                    icon: const Icon(Icons.email_outlined),
                    label: const Text('vishwakarmaabmgroups@gmail.com'),
                  ),
                  TextButton.icon(
                    onPressed: () => _openExternal(
                      context,
                      Uri(scheme: 'tel', path: '+918074395383'),
                      'phone',
                    ),
                    icon: const Icon(Icons.phone_outlined),
                    label: const Text('+91 8074395383'),
                  ),
                  TextButton.icon(
                    onPressed: () => _openExternal(
                      context,
                      Uri(scheme: 'tel', path: '+918121333023'),
                      'phone',
                    ),
                    icon: const Icon(Icons.phone_outlined),
                    label: const Text('+91 8121333023'),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                'Quick links',
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
              Wrap(
                spacing: 4,
                runSpacing: 0,
                children: [
                  for (final page in sitePages)
                    TextButton(
                      onPressed: () => context.go(page.path),
                      child: Text(page.path == '/' ? 'Home' : page.title),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                'Connect with us',
                style: Theme.of(context).textTheme.titleMedium
                    ?.copyWith(fontWeight: FontWeight.w600),
              ),
              Wrap(
                children: [
                  for (final link in _socialLinks)
                    IconButton(
                      tooltip: link.label,
                      onPressed: () =>
                          _openExternal(context, link.uri, link.label),
                      icon: Icon(link.icon),
                    ),
                ],
              ),
              const Divider(height: 24),
              Row(
                children: [
                  const Expanded(child: Text('All rights reserved.')),
                  TextButton.icon(
                    onPressed: () => _scrollToTop(context),
                    icon: const Icon(Icons.keyboard_arrow_up),
                    label: const Text('Back to top'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _scrollToTop(BuildContext context) {
    final position = Scrollable.maybeOf(context)?.position;
    if (position != null) {
      unawaited(
        position.animateTo(
          0,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOut,
        ),
      );
    }
  }

  Future<void> _openExternal(
    BuildContext context,
    Uri uri,
    String description,
  ) async {
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Could not open $description.')));
    }
  }
}

class _FooterSocialLink {
  const _FooterSocialLink({
    required this.label,
    required this.icon,
    required this.uri,
  });

  final String label;
  final IconData icon;
  final Uri uri;
}

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../widgets/site_footer.dart';

class CareerPage extends StatelessWidget {
  const CareerPage({super.key});

  static const _email = 'vishwakarmaabmgroups@gmail.com';

  Future<void> _emailCareers(BuildContext context) async {
    final launched = await launchUrl(
      Uri(
        scheme: 'mailto',
        path: _email,
        queryParameters: {'subject': 'Career application'},
      ),
    );
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open your email app.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text(
          'Career Opportunities',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 8),
        Text(
          'Join Our Growing Team',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 24),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'How to Apply',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                const Text('Send your application including:'),
                const SizedBox(height: 8),
                const _ApplicationRequirement(text: 'Updated resume or CV'),
                const _ApplicationRequirement(
                  text: 'Cover letter highlighting your qualifications and experience',
                ),
                const _ApplicationRequirement(
                  text: 'Portfolio or project references, if applicable',
                ),
                const _ApplicationRequirement(
                  text: 'Contact details and your preferred method of communication',
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: () => _emailCareers(context),
                  icon: const Icon(Icons.mail_outline),
                  label: const Text(_email),
                ),
                const SizedBox(height: 12),
                const Text('Call us: +91 8074395383  |  +91 8121333023'),
              ],
            ),
          ),
        ),
        const SiteFooter(),
      ],
    );
  }
}

class _ApplicationRequirement extends StatelessWidget {
  const _ApplicationRequirement({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle_outline, size: 18),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../widgets/embedded_frame.dart';
import '../../widgets/site_footer.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  static const _email = 'vishwakarmaabmgroups@gmail.com';
  static const _phoneNumbers = ['+91 8074395383', '+91 8121333023'];
  static const _mapEmbedUrl =
      'https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3806.7150661030684!2d78.57819490697729!3d17.36750748167221!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x0:0x0!2zMTfCsDIyJzAzLjAiTiA3OMKwMzQnNDEuNSJF!5e0!3m2!1sen!2sin!4v1707041171599!5m2!1sen!2sin&title=Vishwakarma ABM Engineering Group&markers=color:red%7Clabel:VABM%7C17.36750748167221,78.57819490697729';
  static const _mapsUrl =
      'https://maps.google.com/?q=17.36750748167221,78.57819490697729';

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _messageController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text(
          'Contact Us',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 20),
        ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: EmbeddedFrame(
            src: _mapEmbedUrl,
            title: 'Vishwakarma ABM Engineering Group location map',
            height: 360,
          ),
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton.icon(
            onPressed: () => _openUri(Uri.parse(_mapsUrl)),
            icon: const Icon(Icons.map_outlined),
            label: const Text('Open in Google Maps'),
          ),
        ),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth < 760) {
              return Column(
                children: [
                  _contactDetails(context),
                  const SizedBox(height: 16),
                  _contactForm(context),
                ],
              );
            }
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: _contactDetails(context)),
                const SizedBox(width: 20),
                Expanded(child: _contactForm(context)),
              ],
            );
          },
        ),
        const SiteFooter(),
      ],
    );
  }

  Widget _contactDetails(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Get in Touch', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            const Text(
              'Vishwakarma ABM Engineering Group\n'
              'Sahabhavana Township, Anand Nagar,\n'
              'Nagole, Hyderabad, Telangana - 500068',
            ),
            const SizedBox(height: 16),
            for (final phone in _phoneNumbers)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.phone_outlined),
                title: Text(phone),
                onTap: () => _openUri(
                  Uri(scheme: 'tel', path: phone.replaceAll(' ', '')),
                ),
              ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.email_outlined),
              title: const Text(_email),
              onTap: () => _openUri(Uri(scheme: 'mailto', path: _email)),
            ),
            const SizedBox(height: 8),
            const Text('Registration: UDYAM-TS-09-0106608'),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: () =>
                  _openUri(Uri.parse('https://wa.me/c/918074395383')),
              icon: const Icon(Icons.shopping_bag_outlined),
              label: const Text('View catalogue on WhatsApp'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _contactForm(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Send us a Message',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                  border: OutlineInputBorder(),
                ),
                textInputAction: TextInputAction.next,
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter your name.'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                validator: (value) {
                  final email = value?.trim() ?? '';
                  return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)
                      ? null
                      : 'Enter a valid email address.';
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _phoneController,
                decoration: const InputDecoration(
                  labelText: 'Phone (optional)',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _messageController,
                decoration: const InputDecoration(
                  labelText: 'Message',
                  border: OutlineInputBorder(),
                ),
                minLines: 4,
                maxLines: 8,
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Enter a message.'
                    : null,
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: _submitMessage,
                icon: const Icon(Icons.send_outlined),
                label: const Text('Send message'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _submitMessage() async {
    if (!_formKey.currentState!.validate()) return;
    final uri = Uri(
      scheme: 'mailto',
      path: _email,
      queryParameters: {
        'subject': 'Website enquiry from ${_nameController.text.trim()}',
        'body': [
          'Name: ${_nameController.text.trim()}',
          'Email: ${_emailController.text.trim()}',
          if (_phoneController.text.trim().isNotEmpty)
            'Phone: ${_phoneController.text.trim()}',
          '',
          _messageController.text.trim(),
        ].join('\n'),
      },
    );
    try {
      final launched = await launchUrl(uri);
      if (!launched && mounted) {
        _showLaunchError();
      }
    } on PlatformException {
      if (mounted) _showLaunchError();
    }
  }

  Future<void> _openUri(Uri uri) async {
    final launched = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!launched && mounted) _showLaunchError();
  }

  void _showLaunchError() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Could not open the requested app or page.'),
      ),
    );
  }
}

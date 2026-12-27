import 'package:flutter/material.dart';

import '../../widgets/site_footer.dart';

class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  static const _sections = [
    _ProjectSection(
      title: 'Residential Projects',
      projects: [
        _Project(
          title: 'Villa Projects',
          description: 'Luxury villa designs and construction with modern amenities and aesthetic appeal.',
        ),
        _Project(
          title: 'Apartment Complexes',
          description: 'Multi-unit residential buildings focused on community living and modern facilities.',
        ),
      ],
    ),
    _ProjectSection(
      title: 'Commercial Projects',
      projects: [
        _Project(
          title: 'Office Buildings',
          description:
              'Modern office spaces designed for productivity and comfort.',
        ),
        _Project(
          title: 'Retail Spaces',
          description: 'Contemporary retail environments that enhance the shopping experience.',
        ),
      ],
    ),
    _ProjectSection(
      title: 'Industrial Projects',
      projects: [
        _Project(
          title: 'Factory Buildings',
          description:
              'Efficient and functional industrial spaces for manufacturing.',
        ),
        _Project(
          title: 'Warehouses',
          description:
              'Large-scale storage facilities designed for modern logistics.',
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text(
          'Our Project Works',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 28),
        for (final section in _sections) ...[
          Text(section.title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth > 760 ? 2 : 1;
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: section.projects.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  mainAxisExtent: 150,
                ),
                itemBuilder: (context, index) =>
                    _ProjectCard(project: section.projects[index]),
              );
            },
          ),
          const SizedBox(height: 28),
        ],
        const SiteFooter(),
      ],
    );
  }
}

class _ProjectSection {
  const _ProjectSection({required this.title, required this.projects});

  final String title;
  final List<_Project> projects;
}

class _Project {
  const _Project({required this.title, required this.description});

  final String title;
  final String description;
}

class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.project});

  final _Project project;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(project.title, style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Expanded(child: Text(project.description)),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../../widgets/site_footer.dart';

class MilestonesPage extends StatelessWidget {
  const MilestonesPage({super.key});

  static const _milestones = [
    _Milestone(
      year: '2021',
      headline: 'Founded Vishwakarma ABM Engineering Group',
      sections: [
        _MilestoneSection(
          title: 'Achievements',
          items: ['Successfully completed multiple projects'],
        ),
        _MilestoneSection(
          title: 'Architects & Engineers',
          items: [
            'Elevation design',
            'Building-plan modifications with 3D layout',
            '1BHK, 2BHK, and 3BHK residential building plans',
            'Independent house plans',
            'Structural design for G+2 residential buildings',
          ],
        ),
        _MilestoneSection(
          title: 'Surveying',
          items: [
            'Boundary-level survey and design for precast boundary walls',
            'Area survey and partition',
            'Column marking',
            'Storm-water drainage marking',
          ],
        ),
      ],
    ),
    _Milestone(
      year: '2022',
      headline: 'Additional Services',
      sections: [
        _MilestoneSection(
          title: 'Architects & Engineers',
          items: [
            'Structural design of independent houses',
            'G+5 apartment architectural plans',
            'Venture 3D layout design',
            'Commercial building plans',
          ],
        ),
        _MilestoneSection(
          title: 'Surveying',
          items: [
            'Industrial layout marking',
            'Used a total station for police recruitment, ensuring accurate and transparent distance measurements for long jump and shot put events',
            'Landscape design marking as per drawings',
            'Venture layout marking',
          ],
        ),
      ],
    ),
    _Milestone(
      year: '2023',
      headline: 'Expanded Our Services',
      sections: [
        _MilestoneSection(
          title: 'Architects & Engineers',
          items: ['Duplex house design', 'Advanced 3D modeling'],
        ),
        _MilestoneSection(
          title: 'Surveying',
          items: [
            'Tippan map drawing',
            'Survey work for multinational companies',
            'Expanded services to other states',
          ],
        ),
      ],
    ),
    _Milestone(
      year: '2024',
      headline: 'Achieved significant growth in industrial projects and client satisfaction.',
      highlights: [
        'Introduced a BOSCH GLM 50 laser distance meter for accurate interior work',
      ],
      sections: [
        _MilestoneSection(
          title: 'Architects & Engineers',
          items: ['Farmhouse 3D model', 'Location-map drawing'],
        ),
        _MilestoneSection(
          title: 'Surveying',
          items: [
            'Conducted a 28-acre hill contour survey opposite Bhuvanagiri Hill to estimate earthwork volume',
            'Topographic survey',
            'Structural marking works at Cement Corporation of India (CCI), Tandur',
            'Deflection observation for a load test on Amberpet Bridge, Hyderabad, Telangana',
          ],
        ),
      ],
    ),
    _Milestone(
      year: '2025',
      highlights: [
        'Acquired a LEICA TS07 total station for high-accuracy, 1″ (0.3 mgon) measurements',
      ],
      sections: [
        _MilestoneSection(
          title: 'Architects & Engineers',
          items: [
            'School-building structural design in Tandur',
            'Location-sketch drawing for loan approval',
            'Architectural drawing improvements',
            'Pharmaceutical storage-hall layout for LN Pharmaceuticals in IDA Cherlapally, Hyderabad',
            'Biodegradable plant approval drawings in Patancheruvu, Hyderabad',
          ],
        ),
        _MilestoneSection(
          title: 'Surveying',
          items: [
            'Structural marking at Pennar Industries Limited (PEBS Unit), Sadashivpet, and DRDO’s Research Center Imarat (APJ RCI), Hyderabad',
            'Deflection observations for load tests at BHEL Bridge, Hyderabad, and Telangana’s first longest bowstring girder in Mancheriyal',
            'Building surveys and net-area calculations for road-affected buildings and land',
            'First digital topographic survey of Hyderabad’s Birla Mandir',
            'Survey at ISKCON temple in Nampally, Hyderabad',
            'Generated static points for the NHAI project in Khammam',
            '1 km-radius map report and area partition for DEW Industries at Gingurthy, Tandur',
            'South Central Railway boundary survey and marking at Intekanne, Chintalpalli, Yelgur, and Nekkonda',
          ],
        ),
      ],
    ),
    _Milestone(
      year: '2026',
      highlights: [
        'Attended the Bhuvan Overview Training Programme at the National Remote Sensing Center (NRSC)',
      ],
      sections: [
        _MilestoneSection(
          title: 'Architects & Engineers',
          items: [
            'One-acre venture layout design in Tandur',
            'Farmhouse plan',
            'Process-flow diagrams for GluPlus Consultants',
            '3D building modeling and elevation for VK Laboratories',
            'Property survey reports for banks',
            'Architectural plans, 3D elevations, and plot-layout designs',
          ],
        ),
        _MilestoneSection(
          title: 'Surveying',
          items: [
            'OBH building-level survey at IIIT Hyderabad, Gachibowli',
            'Land-boundary surveys and partition',
            'Jubilee Hills road survey of buildings affected by road widening',
            'Plot demarcation',
            'South Central Railway boundary survey and marking at Mahabubabad, Warangal, Dornakal Junction, and Khammam',
            'Solar-plant inverter-station equipment layout marking in Malkapur, Tandur, Telangana',
            'Solar-panel layout marking in Yernagudem, Andhra Pradesh',
            'Microsoft Data Center survey and marking in Elkatta under Sterling & Wilson',
            'Bridge load-test deflection observations on the AH47/NH48 highway at Shiggaon and Chabbi Cross, Karnataka',
            'Column marking for a hospital building in Mahabubabad',
            'As-built survey for a duplex house',
            'Industrial plant-unit marking at Ramagundam Fertilizers and Chemicals Limited (RFCL), Ramagundam',
            'Surveying and marking at Maha Shiv Shakti Steel Rolling Mills, Palmakole, Telangana',
            'Surveying and marking at Sanzyme Biologics, Karkapatla, Telangana',
            'Road overbridge marking at Gundlapochampally, Telangana; Nidadavolu, Andhra Pradesh; and Bolarum, Telangana',
            'Demarcation and boundary survey for more than 35 acres of land in Nomula, Telangana',
            'C+G+5 building verticality check in Tad Bun, Telangana',
          ],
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
          'Track Record',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: 24),
        for (final milestone in _milestones)
          _MilestoneCard(milestone: milestone),
        const SiteFooter(),
      ],
    );
  }
}

class _Milestone {
  const _Milestone({
    required this.year,
    this.headline,
    this.highlights = const [],
    required this.sections,
  });

  final String year;
  final String? headline;
  final List<String> highlights;
  final List<_MilestoneSection> sections;
}

class _MilestoneSection {
  const _MilestoneSection({required this.title, required this.items});

  final String title;
  final List<String> items;
}

class _MilestoneCard extends StatelessWidget {
  const _MilestoneCard({required this.milestone});

  final _Milestone milestone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(milestone.year, style: theme.textTheme.headlineSmall),
            const Divider(height: 24),
            if (milestone.headline case final headline?) ...[
              Text(headline, style: theme.textTheme.titleMedium),
              const SizedBox(height: 12),
            ],
            for (final highlight in milestone.highlights)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Text(
                  highlight,
                  style: TextStyle(color: theme.colorScheme.primary),
                ),
              ),
            for (final section in milestone.sections) ...[
              Text(section.title, style: theme.textTheme.titleMedium),
              const SizedBox(height: 4),
              for (final item in section.items)
                Padding(
                  padding: const EdgeInsets.only(left: 8, bottom: 4),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('•  '),
                      Expanded(child: Text(item)),
                    ],
                  ),
                ),
              const SizedBox(height: 12),
            ],
          ],
        ),
      ),
    );
  }
}

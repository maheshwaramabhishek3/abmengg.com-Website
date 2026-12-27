class SitePageInfo {
  const SitePageInfo({
    required this.path,
    required this.title,
    required this.description,
  });

  final String path;
  final String title;
  final String description;
}

const sitePages = [
  SitePageInfo(
    path: '/',
    title: 'Vishwakarma ABM Engineering Group',
    description: 'Vishwakarma ABM Engineering Group provides architectural design, structural engineering, construction support, and land surveying.',
  ),
  SitePageInfo(
    path: '/about',
    title: 'About Us',
    description: 'Learn about ABM Engineering Group, its founder, company story, mission, vision, and approach to architecture and engineering.',
  ),
  SitePageInfo(
    path: '/services',
    title: 'Services',
    description: 'Explore ABM services including architectural planning, structural design, 3D elevations, land surveying, and construction support.',
  ),
  SitePageInfo(
    path: '/projects',
    title: 'Projects',
    description: 'Explore ABM Engineering Group work across residential, commercial, and industrial architecture and engineering projects.',
  ),
  SitePageInfo(
    path: '/milestones',
    title: 'Milestones',
    description: 'See ABM Engineering Group milestones and selected company work from 2021 through 2026.',
  ),
  SitePageInfo(
    path: '/gallery',
    title: 'Gallery',
    description: 'Browse 81 ABM project images across architectural design, 3D elevations, structural design, and surveying.',
  ),
  SitePageInfo(
    path: '/updates',
    title: 'Updates',
    description: 'Browse ABM Engineering Group updates and project posts from its Instagram archive.',
  ),
  SitePageInfo(
    path: '/career',
    title: 'Career',
    description: 'Explore career opportunities with ABM Engineering Group and learn how to submit an application.',
  ),
  SitePageInfo(
    path: '/contact',
    title: 'Contact Us',
    description: 'Contact ABM Engineering Group for architectural and engineering enquiries, directions, phone, email, or WhatsApp.',
  ),
];

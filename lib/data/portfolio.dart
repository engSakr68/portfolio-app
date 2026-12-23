import 'dart:ui';

/// Everything the app shows, as published by the website's `portfolio.json`.
class Portfolio {
  const Portfolio({
    required this.websiteUrl,
    required this.cvUrl,
    required this.profile,
    required this.stats,
    required this.apps,
    required this.expertise,
    required this.stack,
    required this.experience,
    required this.education,
  });

  factory Portfolio.fromJson(Map<String, dynamic> json) {
    final version = json['version'];

    if (version != supportedVersion) {
      throw FormatException('Unsupported portfolio version: $version');
    }

    return Portfolio(
      websiteUrl: json['website_url'] as String,
      cvUrl: json['cv_url'] as String?,
      profile: Profile.fromJson(json['profile'] as Map<String, dynamic>),
      stats: _list(json['stats'], Stat.fromJson),
      apps: _list(json['apps'], AppProject.fromJson),
      expertise: _list(json['expertise'], Skill.fromJson),
      stack: _list(json['stack'], StackItem.fromJson),
      experience: _list(json['experience'], Job.fromJson),
      education: Education.fromJson(json['education'] as Map<String, dynamic>),
    );
  }

  static const supportedVersion = 1;

  final String websiteUrl;
  final String? cvUrl;
  final Profile profile;
  final List<Stat> stats;
  final List<AppProject> apps;
  final List<Skill> expertise;
  final List<StackItem> stack;
  final List<Job> experience;
  final Education education;
}

class Profile {
  const Profile({
    required this.name,
    required this.title,
    required this.summary,
    required this.availability,
    required this.location,
    required this.photoUrl,
    required this.email,
    required this.phone,
    required this.linkedInUrl,
    required this.gitHubUrl,
  });

  factory Profile.fromJson(Map<String, dynamic> json) => Profile(
    name: json['name'] as String,
    title: json['title'] as String,
    summary: json['summary'] as String,
    availability: json['availability'] as String,
    location: json['location'] as String,
    photoUrl: json['photo_url'] as String?,
    email: json['email'] as String,
    phone: json['phone'] as String,
    linkedInUrl: json['linkedin_url'] as String,
    gitHubUrl: json['github_url'] as String,
  );

  final String name;
  final String title;
  final String summary;
  final String availability;
  final String location;
  final String? photoUrl;
  final String email;
  final String phone;
  final String linkedInUrl;
  final String gitHubUrl;

  /// The phone number as links need it: digits only, country code first.
  String get phoneDigits => phone.replaceAll(RegExp(r'\D'), '');
}

class Stat {
  const Stat({required this.value, required this.unit, required this.label});

  factory Stat.fromJson(Map<String, dynamic> json) => Stat(
    value: json['value'] as String,
    unit: json['unit'] as String,
    label: json['label'] as String,
  );

  final String value;
  final String unit;
  final String label;
}

class AppProject {
  const AppProject({
    required this.slug,
    required this.name,
    required this.nativeName,
    required this.glyph,
    required this.color,
    required this.iconUrl,
    required this.screenshotUrls,
    required this.hasTabletScreenshots,
    required this.company,
    required this.role,
    required this.category,
    required this.platforms,
    required this.technologies,
    required this.summary,
    required this.links,
  });

  factory AppProject.fromJson(Map<String, dynamic> json) => AppProject(
    slug: json['slug'] as String,
    name: json['name'] as String,
    nativeName: json['native_name'] as String?,
    glyph: json['glyph'] as String,
    color: _color(json['color'] as String),
    iconUrl: json['icon_url'] as String?,
    screenshotUrls: _strings(json['screenshot_urls']),
    hasTabletScreenshots: json['screenshot_shape'] == 'tablet',
    company: json['company'] as String?,
    role: json['role'] as String?,
    category: json['category'] as String?,
    platforms: _strings(json['platforms']),
    technologies: _strings(json['technologies']),
    summary: json['summary'] as String,
    links: _list(json['links'], StoreLink.fromJson),
  );

  final String slug;
  final String name;
  final String? nativeName;
  final String glyph;
  final Color color;
  final String? iconUrl;
  final List<String> screenshotUrls;
  final bool hasTabletScreenshots;
  final String? company;
  final String? role;
  final String? category;
  final List<String> platforms;
  final List<String> technologies;
  final String summary;
  final List<StoreLink> links;

  /// The category and company in one line, such as "Sports · Built at MolTaqa".
  String get subtitle =>
      [category, if (company != null) 'Built at $company'].nonNulls.join(' · ');
}

class StoreLink {
  const StoreLink({required this.store, required this.url});

  factory StoreLink.fromJson(Map<String, dynamic> json) =>
      StoreLink(store: json['store'] as String, url: json['url'] as String);

  final String store;
  final String url;
}

class Skill {
  const Skill({required this.icon, required this.title, required this.summary});

  factory Skill.fromJson(Map<String, dynamic> json) => Skill(
    icon: json['icon'] as String,
    title: json['title'] as String,
    summary: json['summary'] as String,
  );

  final String icon;
  final String title;
  final String summary;
}

class StackItem {
  const StackItem({
    required this.name,
    required this.area,
    required this.level,
    required this.detail,
  });

  factory StackItem.fromJson(Map<String, dynamic> json) => StackItem(
    name: json['name'] as String,
    area: json['area'] as String,
    level: json['level'] as String,
    detail: json['detail'] as String,
  );

  final String name;
  final String area;
  final String level;
  final String detail;

  bool get isCore => level == 'Core';
}

class Job {
  const Job({
    required this.period,
    required this.role,
    required this.company,
    required this.logoUrl,
    required this.initials,
    required this.context,
    required this.description,
    required this.highlights,
    required this.tags,
  });

  factory Job.fromJson(Map<String, dynamic> json) => Job(
    period: json['period'] as String,
    role: json['role'] as String,
    company: json['company'] as String,
    logoUrl: json['logo_url'] as String?,
    initials: json['initials'] as String? ?? '',
    context: json['context'] as String?,
    description: json['description'] as String?,
    highlights: _strings(json['highlights']),
    tags: _strings(json['tags']),
  );

  final String period;
  final String role;
  final String company;
  final String? logoUrl;
  final String initials;
  final String? context;
  final String? description;
  final List<String> highlights;
  final List<String> tags;
}

class Education {
  const Education({
    required this.period,
    required this.degree,
    required this.school,
  });

  factory Education.fromJson(Map<String, dynamic> json) => Education(
    period: json['period'] as String,
    degree: json['degree'] as String,
    school: json['school'] as String,
  );

  final String period;
  final String degree;
  final String school;
}

List<T> _list<T>(Object? json, T Function(Map<String, dynamic>) fromJson) => [
  for (final item in json as List<dynamic>? ?? const [])
    fromJson(item as Map<String, dynamic>),
];

List<String> _strings(Object? json) => [
  for (final item in json as List<dynamic>? ?? const []) item as String,
];

Color _color(String hex) =>
    Color(0xFF000000 | int.parse(hex.substring(1), radix: 16));

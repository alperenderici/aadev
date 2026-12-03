/// What an entry is, so jobs are never mistaken for projects
enum ExperienceKind {
  /// A company or venture I worked at
  job,

  /// Something I built and own
  product,

  /// Delivered for someone else
  client,
}

/// Model for work experience/projects
class ExperienceModel {
  final String id;
  final String titleKey; // Localization key
  final String descriptionKey; // Localization key
  final ExperienceKind kind;

  /// Localization key: my role for a job, the category for a project
  final String labelKey;
  final String? companyLogo;
  final String? screenshot;
  final String? additionalScreenshot;

  /// Extra images shown below [additionalScreenshot], in order.
  final List<String> extraImages;
  final List<String> technologies;
  final String? liveUrl;
  final String? githubUrl;
  final DateTime? startDate;
  final DateTime? endDate;
  final bool isCurrent;
  final bool isStopped;

  /// Still being built; labelled "Ongoing" and listed without dates
  final bool isOngoing;

  const ExperienceModel({
    required this.id,
    required this.titleKey,
    required this.descriptionKey,
    required this.kind,
    required this.labelKey,
    this.companyLogo,
    this.screenshot,
    this.additionalScreenshot,
    this.extraImages = const [],
    required this.technologies,
    this.liveUrl,
    this.githubUrl,
    this.startDate,
    this.endDate,
    this.isCurrent = false,
    this.isStopped = false,
    this.isOngoing = false,
  });

  String get duration {
    if (startDate == null) return '';

    final monthNames = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];

    final startMonth = monthNames[startDate!.month - 1];
    final startYear = startDate!.year;

    if (isCurrent) {
      final now = DateTime.now();
      final startedThisMonth =
          startDate!.year == now.year && startDate!.month == now.month;
      return startedThisMonth
          ? '$startMonth $startYear'
          : '$startMonth $startYear - Present';
    }

    if (endDate == null) return '$startMonth $startYear';

    final endMonth = monthNames[endDate!.month - 1];
    final endYear = endDate!.year;

    return '$startMonth $startYear - $endMonth $endYear';
  }
}

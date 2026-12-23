import 'package:portfolio/features/home/model/icon_item_model.dart';
import 'package:portfolio/features/home/model/job_model.dart';
import 'package:portfolio/features/home/model/project_model.dart';
import 'package:portfolio/features/home/model/stat_model.dart';

class PortfolioModel {
  const PortfolioModel({
    required this.name,
    required this.headline,
    required this.intro,
    required this.about,
    required this.contactTitle,
    required this.location,
    required this.emails,
    required this.phone,
    required this.linkedInUrl,
    required this.cvPath,
    required this.stats,
    required this.projects,
    required this.jobs,
    required this.skills,
    required this.education,
  });

  factory PortfolioModel.fromJson(Map<String, dynamic> json) {
    return PortfolioModel(
      name: json['name'] as String,
      headline: json['headline'] as String,
      intro: json['intro'] as String,
      about: json['about'] as String,
      contactTitle: json['contactTitle'] as String,
      location: json['location'] as String,
      emails: (json['emails'] as List).cast<String>(),
      phone: json['phone'] as String,
      linkedInUrl: json['linkedInUrl'] as String,
      cvPath: json['cvPath'] as String,
      stats: _parseList(json['stats'], StatModel.fromJson),
      projects: _parseList(json['projects'], ProjectModel.fromJson),
      jobs: _parseList(json['jobs'], JobModel.fromJson),
      skills: _parseList(json['skills'], IconItemModel.fromJson),
      education: _parseList(json['education'], IconItemModel.fromJson),
    );
  }

  final String name;
  final String headline;
  final String intro;
  final String about;
  final String contactTitle;
  final String location;

  /// The first one is used by the "Email me" button.
  final List<String> emails;

  /// With country code, like +9779800000000.
  final String phone;
  final String linkedInUrl;
  final String cvPath;
  final List<StatModel> stats;
  final List<ProjectModel> projects;
  final List<JobModel> jobs;
  final List<IconItemModel> skills;
  final List<IconItemModel> education;

  Uri get callUri => Uri(scheme: 'tel', path: phone);

  Uri get whatsAppUri => Uri.https('wa.me', phone.replaceFirst('+', ''));

  Uri get viberUri => Uri(
    scheme: 'viber',
    host: 'chat',
    queryParameters: {'number': phone},
  );

  Uri get linkedInUri => Uri.parse(linkedInUrl);

  /// The CV is served from `web/`, next to index.html.
  Uri get cvUri => Uri.base.resolve(cvPath);

  Uri emailUri(String email) => Uri(scheme: 'mailto', path: email);

  static List<T> _parseList<T>(
    dynamic json,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    return (json as List)
        .map((e) => fromJson(e as Map<String, dynamic>))
        .toList();
  }
}

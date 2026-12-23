import 'package:material_ui/material_ui.dart';
import 'package:portfolio/common/util/icon_utils.dart';
import 'package:portfolio/features/home/model/icon_item_model.dart';

class ProjectModel {
  const ProjectModel({
    required this.icon,
    required this.title,
    required this.company,
    required this.description,
    required this.features,
    required this.isFeatured,
    required this.isDark,
    required this.backgroundColor,
    required this.accentColor,
    required this.descriptionColor,
  });

  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    return ProjectModel(
      icon: IconUtils.fromName(json['icon'] as String),
      title: json['title'] as String,
      company: json['company'] as String,
      description: json['description'] as String,
      features: (json['features'] as List)
          .map((e) => IconItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      isFeatured: json['isFeatured'] as bool,
      isDark: json['isDark'] as bool,
      backgroundColor: _parseColor(json['backgroundColor'] as String),
      accentColor: _parseColor(json['accentColor'] as String),
      descriptionColor: _parseColor(json['descriptionColor'] as String),
    );
  }

  final IconData icon;
  final String title;
  final String company;
  final String description;
  final List<IconItemModel> features;

  /// Featured projects get a full-width card.
  final bool isFeatured;

  /// Whether the background needs white text.
  final bool isDark;
  final Color backgroundColor;
  final Color accentColor;
  final Color descriptionColor;

  static Color _parseColor(String hex) => Color(int.parse('FF$hex', radix: 16));
}

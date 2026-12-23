import 'package:material_ui/material_ui.dart';
import 'package:portfolio/common/util/icon_utils.dart';

/// An icon with text: a project feature, a skill or an education entry.
class IconItemModel {
  const IconItemModel({
    required this.icon,
    required this.title,
    this.description = '',
  });

  factory IconItemModel.fromJson(Map<String, dynamic> json) {
    return IconItemModel(
      icon: IconUtils.fromName(json['icon'] as String),
      title: json['title'] as String,
      description: json['description'] as String? ?? '',
    );
  }

  final IconData icon;
  final String title;
  final String description;
}

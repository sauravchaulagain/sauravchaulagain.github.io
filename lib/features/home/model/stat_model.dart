class StatModel {
  const StatModel({required this.value, required this.label});

  factory StatModel.fromJson(Map<String, dynamic> json) {
    return StatModel(
      value: json['value'] as String,
      label: json['label'] as String,
    );
  }

  final String value;
  final String label;
}

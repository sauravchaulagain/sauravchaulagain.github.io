class JobModel {
  const JobModel({
    required this.period,
    required this.role,
    required this.company,
  });

  factory JobModel.fromJson(Map<String, dynamic> json) {
    return JobModel(
      period: json['period'] as String,
      role: json['role'] as String,
      company: json['company'] as String,
    );
  }

  final String period;
  final String role;
  final String company;
}

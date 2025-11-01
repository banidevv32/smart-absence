class SubjectModel {
  final String id;
  String name;
  String code;
  String description;
  int creditHours;
  String category;
  List<String> levels;
  bool isActive;
  String icon;

  SubjectModel({
    required this.id,
    required this.name,
    required this.code,
    required this.description,
    required this.creditHours,
    required this.category,
    required this.levels,
    required this.isActive,
    required this.icon,
  });

  factory SubjectModel.fromJson(Map<String, dynamic> json) {
    return SubjectModel(
      id: json['id'] as String,
      name: json['name'] as String,
      code: json['code'] as String,
      description: json['description'] as String,
      creditHours: json['creditHours'] as int,
      category: json['category'] as String,
      levels: List<String>.from(json['levels'] as List),
      isActive: json['isActive'] as bool,
      icon: json['icon'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'code': code,
      'description': description,
      'creditHours': creditHours,
      'category': category,
      'levels': levels,
      'isActive': isActive,
      'icon': icon,
    };
  }
}

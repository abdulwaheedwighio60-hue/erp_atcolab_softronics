class CompanyModel {
  final String id;
  final String name;

  const CompanyModel({
    required this.id,
    required this.name,
  });

  String get displayName => '$id - $name';
}
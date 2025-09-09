import 'package:hive/hive.dart';

part 'repositories_model.g.dart';

@HiveType(typeId: 0)
class RepositoryModel extends HiveObject {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final String owner;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final int stars;

  RepositoryModel({
    required this.name,
    required this.owner,
    required this.description,
    required this.stars,
  });

  factory RepositoryModel.fromJson(Map<String, dynamic> json) {
    return RepositoryModel(
      name: json['name'],
      owner: json['owner']['login'],
      description: json['description'] ?? '',  // Handle null safely
      stars: json['stargazers_count'],
    );
  }
}

import 'package:hive/hive.dart';


part 'repo_detail_model.g.dart';

@HiveType(typeId: 1)
class RepositoryDetailModel extends HiveObject {
  @HiveField(0)
  final String name;

  @HiveField(1)
  final String fullName;

  @HiveField(2)
  final String description;

  @HiveField(3)
  final String updatedAt;

  @HiveField(4)
  final int stargazersCount;

  @HiveField(5)
  final int forks;

  @HiveField(6)
  final Owner owner;

  RepositoryDetailModel({
    required this.name,
    required this.fullName,
    required this.description,
    required this.updatedAt,
    required this.stargazersCount,
    required this.forks,
    required this.owner,
  });

  factory RepositoryDetailModel.fromJson(Map<String, dynamic> json) {
    return RepositoryDetailModel(
      name: json['name'] ?? '',
      fullName: json['full_name'] ?? '',
      description: json['description'] ?? '',
      updatedAt: json['updated_at'] ?? '',
      stargazersCount: json['stargazers_count'] ?? 0,
      forks: json['forks'] ?? 0,
      owner: Owner.fromJson(json['owner']),
    );
  }
}

@HiveType(typeId: 2)
class Owner extends HiveObject {
  @HiveField(0)
  final String login;

  @HiveField(1)
  final String avatarUrl;

  @HiveField(2)
  final String githubUrl;

  Owner({
    required this.login,
    required this.avatarUrl,
    required this.githubUrl,
  });

  factory Owner.fromJson(Map<String, dynamic> json) {
    return Owner(
      login: json['login'] ?? '',
      avatarUrl: json['avatar_url'] ?? '',
      githubUrl: json['html_url'] ?? '',
    );
  }
}

import 'package:hive/hive.dart';

import '../../models/local_model/repositories_model.dart';

List<RepositoryModel> loadCachedRepositories() {
  final box = Hive.box<RepositoryModel>('repositories');

  final List<RepositoryModel> repos = box.values.toList()
    ..sort((a, b) => b.stars.compareTo(a.stars));

  return repos;
}

Future<void> cacheRepositories(List<RepositoryModel> repositories) async {
  final box = Hive.box<RepositoryModel>('repositories');

  await box.clear();

  final Map<String, RepositoryModel> repoMap = {
    for (var repo in repositories) repo.name: repo
  };

  await box.putAll(repoMap);
}
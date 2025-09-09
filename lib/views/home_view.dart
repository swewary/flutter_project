import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../providers/repositories_provider.dart';
import 'component/appbar.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  late ScrollController _scrollController;

  @override
  void initState() {
    super.initState();

    _scrollController = ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<RepositoriesProvider>(context, listen: false);
      provider.fetchData();
    });

    _scrollController.addListener(() {
      final provider = Provider.of<RepositoriesProvider>(context, listen: false);
      if (_scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 100 &&
          !provider.isPageLoading) {
        provider.fetchNextPage();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: buildAppBar(
        pageTitle: AppLocalizations.of(context).translate('homeTitle'),
        context: context,
      ),
      body: Consumer<RepositoriesProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (provider.errorMessage != null) {
            return Center(child: Text('Error: ${provider.errorMessage}'));
          } else if (provider.repositories.isNotEmpty) {
            return SizedBox(
              height: size.height - 150,
              child: ListView.builder(
                controller: _scrollController,
                itemCount:
                    provider.repositories.length + (provider.isPageLoading ? 1 : 0),
                padding: const EdgeInsets.all(12),
                itemBuilder: (context, index) {
                  if (index < provider.repositories.length) {
                    final repository = provider.repositories[index];

                    return InkWell(
                      onTap: (){

                      },
                      child: Card(
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: ListTile(
                          title: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: size.width - 150,
                                child: Text(
                                  repository.name.toUpperCase(),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                                ),
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(Icons.star, size: 15,),
                                  Text(
                                    "${repository.stars}",
                                    style: TextStyle(fontSize: 15,),
                                  ),
                                ],
                              )
                            ],
                          ),
                          subtitle: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(repository.owner),
                              SizedBox(height: 10,),
                              Text(repository.description,
                                maxLines: 3,
                                overflow: TextOverflow.ellipsis,),
                            ],
                          ),
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              '/repo-details',
                              arguments: {'owner': repository.owner, 'repo': repository.name},
                            );
                          },
                        ),
                      ),
                    );
                  } else {
                    // Show a loading indicator while loading more pages
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Center(child: CircularProgressIndicator()),
                    );
                  }
                },
              ),
            );
          } else {
            return const Center(child: Text('No Data'));
          }
        },
      ),
    );
  }
}

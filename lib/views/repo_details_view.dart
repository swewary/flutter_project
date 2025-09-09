import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../providers/repo_details_provider.dart';
import 'component/appbar.dart';


class RepoDetailsView extends StatefulWidget {
  final Map arg;
  const RepoDetailsView({super.key, required this.arg});

  @override
  State<RepoDetailsView> createState() => _RepoDetailsViewState();
}

class _RepoDetailsViewState extends State<RepoDetailsView> {
  late String text;
  static const IconData fork = IconData(0xf050c, fontFamily: 'MaterialIcons');

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<RepoDetailsProvider>(
        context,
        listen: false,
      ).fetchData(owner: widget.arg['owner'], repo: widget.arg['repo']);
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<RepoDetailsProvider>(context);
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: buildAppBar(
        pageTitle: 'Details',
        context: context,
      ),
      body: Consumer<RepoDetailsProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (provider.errorMessage != null) {
            return Center(child: Text('Error: ${provider.errorMessage}'));
          } else if (provider.repoData != null) {
            final Uri _url = Uri.parse(provider.repoData!.owner.githubUrl);
            return SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(18.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: size.width - 250,
                          child: Text(
                            provider.repoData!.fullName.toUpperCase(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                          ),
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Icon(Icons.star, size: 15,),
                            Text(
                              "${provider.repoData!.stargazersCount}",
                              style: TextStyle(fontSize: 15,),
                            ),
                            SizedBox(width: 10,),
                            Icon(FontAwesomeIcons.codeFork, size: 12),
                            Text(
                              "Fork: ${provider.repoData!.forks}",
                              style: TextStyle(fontSize: 15,),
                            ),
                          ],
                        ),
                      ],
                    ),
                    Card(
                      margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      elevation: 4,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            ClipOval(
                              child: Image.network(
                                provider.repoData!.owner.avatarUrl,
                                width: 74,
                                height: 74,
                                fit: BoxFit.contain, // ensures the whole image fits inside the circle
                              ),
                            ),
                            SizedBox(height: 10,),
                            Text(
                              provider.repoData!.owner.login,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(FontAwesomeIcons.github, size: 16,),
                                SizedBox(width: 5,),
                                InkWell(
                                  onTap: () async {_launchUrl(_url);},
                                  child: Container(
                                    decoration: BoxDecoration(
                                      border: Border(
                                        bottom: BorderSide(
                                          width: 1.0,
                                        ),
                                      ),
                                    ),
                                    child: Text(
                                      provider.repoData!.owner.githubUrl,
                                    ),
                                  ),
                                ),
                              ],
                            ),
              
                            const SizedBox(height: 8),
              
                            // Last updated
                            Text(
                              "Last Updated: ${provider.repoData!.updatedAt}",
                              style: const TextStyle(fontSize: 12, color: Colors.blueGrey),
                            ),
                          ],
                        ),
                      ),
                    ),
              
                    Text(
                      provider.repoData!.description,
                      style: TextStyle(fontSize: 15),
                    ),
              
                  ],
                ),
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

Future<void> _launchUrl(url) async {
  if (!await launchUrl(url)) {
    throw Exception('Could not launch $url');
  }
}

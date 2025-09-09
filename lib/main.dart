import 'package:boilerplate/providers/languageProvider.dart';
import 'package:boilerplate/providers/repo_details_provider.dart';
import 'package:boilerplate/providers/repositories_provider.dart';
import 'package:boilerplate/providers/themeProvider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive/hive.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'l10n/app_localizations.dart';

import 'core/routes/app_router.dart';
import 'core/themes/app_theme.dart';
import 'models/local_model/repositories_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Get Local Language Code
  SharedPreferences prefs = await SharedPreferences.getInstance();
  String? langCode = prefs.getString('local_lung');
  bool? isDarkMode = prefs.getBool('isDarkMode');
  // Load .env
  await dotenv.load();

  final dir = await getApplicationDocumentsDirectory();
  Hive.init(dir.path);

  Hive.registerAdapter(RepositoryModelAdapter());

  await Hive.openBox<RepositoryModel>('repositories');

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider(isDarkMode ?? false,)),
        ChangeNotifierProvider(create: (_) => LanguageProvider(langCode != null ? Locale(langCode) : const Locale('en'),)),
        ChangeNotifierProvider(create: (_) => RepositoriesProvider()),
        ChangeNotifierProvider(create: (_) => RepoDetailsProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final localeProvider = Provider.of<LanguageProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    return MaterialApp(
      title: 'Flutter Exam',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.themeMode,
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      onGenerateRoute: AppRoutes.generateRoute,
      locale: localeProvider.locale,
      supportedLocales: AppLocalizations.all,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    );
  }
}



import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/languageProvider.dart';
import '../../providers/themeProvider.dart';


// app bar methods:-----------------------------------------------------------

PreferredSizeWidget buildAppBar({required String pageTitle, required BuildContext context}) {
  return AppBar(
    title: Text(pageTitle),
    actions: _buildActions(context),
  );
}

List<Widget> _buildActions(BuildContext context) {
  return <Widget>[
    _buildLanguageButton(context),
    _buildThemeButton(context),
  ];
}

Widget _buildThemeButton(BuildContext context) {
  final themeProvider = context.watch<ThemeProvider>();
  return IconButton(
    onPressed: () {
      context.read<ThemeProvider>().toggleTheme();
    },
    icon: Icon(
      themeProvider.isDarkMode ? Icons.brightness_5 : Icons.brightness_3,
    ),
  );
}


Widget _buildLanguageButton(BuildContext context) {
  return IconButton(
    onPressed: () {
      _buildLanguageDialog(context);
    },
    icon: const Icon(Icons.language),
  );
}

void _buildLanguageDialog(BuildContext context) {
  final languageProvider = context.read<LanguageProvider>();
  final themeProvider = context.read<ThemeProvider>();

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(AppLocalizations.of(context).translate('chooseLang')),
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        content: SizedBox(
          width: double.maxFinite,
          child: ListView(
            shrinkWrap: true,
            children: languageProvider.supportedLanguages.map((language) {
              return ListTile(
                title: Text(
                  language.language,
                  style: TextStyle(
                    color: languageProvider.locale == language.locale
                        ? Theme.of(context).primaryColor
                        : themeProvider.isDarkMode
                        ? Colors.white
                        : Colors.black,
                  ),
                ),
                onTap: () {
                  Navigator.of(context).pop();
                  languageProvider.changeLanguage(language.locale);
                },
              );
            }).toList(),
          ),
        ),
      );
    },
  );
}

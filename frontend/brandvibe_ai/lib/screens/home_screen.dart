import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';
import 'upload_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.languageNotifier});

  final AppLanguageNotifier languageNotifier;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<AppLanguage>(
      valueListenable: languageNotifier,
      builder: (context, language, _) {
        return Scaffold(
          appBar: AppBar(
            title: Text(AppStrings.t(language, 'title')),
            actions: [
              TextButton(
                onPressed: languageNotifier.toggle,
                child: Text(AppStrings.t(language, 'toggleLanguage')),
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  AppStrings.t(language, 'subtitle'),
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: () {
                    Navigator.of(context).push(
                      PageRouteBuilder(
                        pageBuilder: (_, __, ___) => UploadScreen(
                          languageNotifier: languageNotifier,
                        ),
                        transitionsBuilder: (_, animation, __, child) {
                          return FadeTransition(
                            opacity: CurvedAnimation(
                              parent: animation,
                              curve: Curves.easeOutCubic,
                            ),
                            child: child,
                          );
                        },
                      ),
                    );
                  },
                  child: Text(AppStrings.t(language, 'goToUpload')),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

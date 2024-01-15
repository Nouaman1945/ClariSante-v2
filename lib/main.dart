import 'package:flutter/material.dart';
import 'package:projectt/screens/Onboarding.dart';
import 'package:provider/provider.dart';
import './utils/app_state.dart'; // Import the AppState class

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => AppState(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<AppState>(
      builder: (context, appState, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: appState.themeData,
          locale: appState.appLocale,
          supportedLocales: [
            const Locale('en'),
            const Locale('fr'),
            const Locale('es'),
            const Locale('de'),
          ],
          localizationsDelegates: [
            // Add your localization delegates
            // ...
            DefaultMaterialLocalizations.delegate,
            DefaultWidgetsLocalizations.delegate,
          ],
          home: Onboarding(),
        );
      },
    );
  }
}

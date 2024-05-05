import 'package:flutter/material.dart';
import 'package:projectt/screens/Onboarding.dart';
import 'package:projectt/screens/HomeScreen.dart';
import 'package:projectt/screens/Langue.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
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
            DefaultMaterialLocalizations.delegate,
            DefaultWidgetsLocalizations.delegate,
          ],
          home: FutureBuilder(
            // Initialize SharedPreferences
            future: SharedPreferences.getInstance(),
            builder: (BuildContext context, AsyncSnapshot<SharedPreferences> snapshot) {
              if (!snapshot.hasData) {
                return CircularProgressIndicator(); // Loading indicator while waiting
              }
              var isDisclaimerAccepted = snapshot.data!.getBool('disclaimerAccepted') ?? false;
              // Check if disclaimer is accepted
              if (isDisclaimerAccepted) {
                return HomeScreen(); // If accepted, go to HomeScreen
              } else {
                return Onboarding(); // If not accepted, go to Onboarding screen
              }
            },
          ),
        );
      },
    );
  }
}
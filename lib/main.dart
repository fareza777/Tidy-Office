import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/splash_sequence_screen.dart';
import 'state/game_app_state.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
  ]);
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );

  final appState = GameAppState();
  await appState.bootstrap();

  runApp(TidyOfficeApp(appState: appState));
}

class TidyOfficeApp extends StatelessWidget {
  final GameAppState appState;

  const TidyOfficeApp({super.key, required this.appState});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: appState,
      builder: (context, _) {
        return MaterialApp(
          title: 'Tidy Office',
          debugShowCheckedModeBanner: false,
          theme: buildAppTheme(appState.data.themeStyle),
          home: SplashSequenceScreen(appState: appState),
        );
      },
    );
  }
}

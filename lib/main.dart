import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:app_store/core/constants/fonts.dart';
import 'package:app_store/core/routes/router.dart';
import 'package:app_store/core/routes/routes.dart';
import 'package:app_store/features/auth/presentation/managers/auth_provider.dart';
import 'package:app_store/features/auth/presentation/view/pages/login.dart';
import 'package:app_store/firebase_options.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.android);
  SystemChrome.setSystemUIOverlayStyle(
    SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => Authprovider())],
      child: const Main(),
    ),
  );
}

class Main extends StatelessWidget {
  const Main({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(fontFamily: AppFonts.MainFont),
      debugShowCheckedModeBanner: false,
      initialRoute: AppRouter.login,
      routes: AppRoutes.routes,
    );
  }
}

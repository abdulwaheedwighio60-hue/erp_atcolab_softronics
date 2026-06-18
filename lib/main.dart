import 'package:erp_atcolab/src/provider/user_detail_provider.dart';
import 'package:erp_atcolab/src/screens/login_screen.dart';
import 'package:erp_atcolab/src/services/user_authentication.dart';
import 'package:erp_atcolab/src/utils/media_query.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    screenWidth = MediaQuery.of(context).size.width;
    screenHeight = MediaQuery.of(context).size.height;

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
            create: (context) => UserAuthentication(),
        ),
        ChangeNotifierProvider(
            create: (context)=> UserDetailProvider()
        ),
      ],
      child: MaterialApp(

        debugShowCheckedModeBanner: false,
        title: 'Softronic',

        theme: ThemeData(
          useMaterial3: true,
          fontFamily: 'Inter',
          scaffoldBackgroundColor:
          const Color(0xFF07141D),

          colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF69BE45),
            primary: const Color(0xFF69BE45),
            brightness: Brightness.light,
          ),

          inputDecorationTheme:
          const InputDecorationTheme(
            floatingLabelBehavior:
            FloatingLabelBehavior.never,
          ),

          snackBarTheme: SnackBarThemeData(
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),

        home: const LoginPage(),
      ),
    );
  }
}
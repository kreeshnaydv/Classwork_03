import 'package:material_ui/material_ui.dart';

import 'app_theme.dart';

import 'pages/dashboard_page.dart';


void main() {

  runApp(const MyApp());

}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override

  Widget build(BuildContext context) {

    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: 'My Second App',

      theme: ThemeData(

        useMaterial3: true,

        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.accent),

        scaffoldBackgroundColor: const Color.fromARGB(255, 64, 51, 6),

        appBarTheme: const AppBarTheme(

          backgroundColor: Color.fromARGB(255, 116, 96, 99),

          foregroundColor: AppColors.text,

          centerTitle: true,

          elevation: 0,

        ),

        inputDecorationTheme: InputDecorationTheme(

          filled: true,

          fillColor: const Color.fromARGB(139, 127, 120, 132),

          contentPadding: const EdgeInsets.symmetric(

            horizontal: 20,

            vertical: 22,

          ),

          labelStyle: const TextStyle(color: Color.fromARGB(255, 127, 127, 127)),

          border: OutlineInputBorder(

            borderRadius: BorderRadius.circular(12),

            borderSide: const BorderSide(color: Color.fromARGB(255, 100, 99, 100)),

          ),

          enabledBorder: OutlineInputBorder(

            borderRadius: BorderRadius.circular(12),

            borderSide: const BorderSide(color: Color.fromARGB(255, 113, 100, 83)),

          ),

          focusedBorder: OutlineInputBorder(

            borderRadius: BorderRadius.circular(12),

            borderSide: const BorderSide(color: Color.fromARGB(255, 133, 130, 138), width: 2),

          ),

          errorStyle: const TextStyle(color: Color.fromARGB(255, 119, 66, 63)),

          errorBorder: OutlineInputBorder(

            borderRadius: BorderRadius.circular(12),

            borderSide: const BorderSide(color: Color.fromARGB(255, 125, 71, 68)),

          ),

          focusedErrorBorder: OutlineInputBorder(

            borderRadius: BorderRadius.circular(12),

            borderSide: const BorderSide(color: Color.fromARGB(255, 90, 59, 56), width: 2),

          ),

        ),

        elevatedButtonTheme: ElevatedButtonThemeData(

          style: ElevatedButton.styleFrom(

            backgroundColor: const Color.fromARGB(255, 86, 79, 95),

            foregroundColor: AppColors.buttonText,

            elevation: 2,

            minimumSize: const Size(double.infinity, 60),

            shape: const StadiumBorder(),

            textStyle: const TextStyle(

              fontSize: 18,

              fontWeight: FontWeight.w600,

            ),

          ),

        ),

      ),

      home: const Dashboard(),

    );

  }

}
 
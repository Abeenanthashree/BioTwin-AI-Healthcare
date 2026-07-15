import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const BioTwinAI());
}

class BioTwinAI extends StatelessWidget {
  const BioTwinAI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      debugShowCheckedModeBanner: false,

      title: "BioTwin AI",

      theme: ThemeData(

        useMaterial3: true,

        colorSchemeSeed: Colors.blue,

        textTheme:
            GoogleFonts.poppinsTextTheme(),

        scaffoldBackgroundColor:
            const Color(0xffF5F9FF),

      ),

      home: const SplashScreen(),
    );
  }
}

import 'dart:async';

import 'package:flutter/material.dart';

import 'package:animated_text_kit/animated_text_kit.dart';

import 'package:flutter_spinkit/flutter_spinkit.dart';

import 'login_screen.dart';

class SplashScreen extends StatefulWidget {

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState
    extends State<SplashScreen> {

  @override
  void initState() {

    super.initState();

    Timer(

      const Duration(seconds: 5),

      () {

        Navigator.pushReplacement(

          context,

          MaterialPageRoute(

            builder: (_) =>
                const LoginScreen(),

          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Container(

        width: double.infinity,

        decoration: const BoxDecoration(

          gradient: LinearGradient(

            begin: Alignment.topLeft,

            end: Alignment.bottomRight,

            colors: [

              Color(0xff1565C0),

              Color(0xff1E88E5),

              Color(0xff42A5F5),

              Color(0xff81D4FA)

            ],

          ),

        ),

        child: Stack(

          children: [

            Positioned(

              top: -50,

              left: -30,

              child: Container(

                width: 180,

                height: 180,

                decoration: BoxDecoration(

                  color: Colors.white.withOpacity(.08),

                  shape: BoxShape.circle,

                ),

              ),

            ),

            Positioned(

              bottom: -70,

              right: -40,

              child: Container(

                width: 220,

                height: 220,

                decoration: BoxDecoration(

                  color: Colors.white.withOpacity(.08),

                  shape: BoxShape.circle,

                ),

              ),

            ),

            Center(

              child: Column(

                mainAxisAlignment:
                    MainAxisAlignment.center,

                children: [

                  Hero(

                    tag: "logo",

                    child: Container(

                      width: 150,

                      height: 150,

                      decoration: BoxDecoration(

                        color: Colors.white,

                        borderRadius:
                            BorderRadius.circular(30),

                        boxShadow: const [

                          BoxShadow(

                            blurRadius: 20,

                            color: Colors.black26,

                          )

                        ],

                      ),

                      child: const Icon(

                        Icons.monitor_heart,

                        size: 90,

                        color: Colors.red,

                      ),

                    ),

                  ),

                  const SizedBox(height: 40),

                  DefaultTextStyle(

                    style: const TextStyle(

                      fontSize: 36,

                      fontWeight:
                          FontWeight.bold,

                      color: Colors.white,

                    ),

                    child: AnimatedTextKit(

                      repeatForever: true,

                      animatedTexts: [

                        FadeAnimatedText(
                          "BioTwin AI",
                        ),

                        FadeAnimatedText(
                          "Digital Twin",
                        ),

                        FadeAnimatedText(
                          "Patient Health",
                        ),

                      ],

                    ),

                  ),

                  const SizedBox(height: 20),

                  const Text(

                    "AI Powered Healthcare Platform",

                    style: TextStyle(

                      color: Colors.white,

                      fontSize: 18,

                    ),

                  ),

                  const SizedBox(height: 50),

                  const SpinKitPulse(

                    color: Colors.white,

                    size: 55,

                  ),

                  const SizedBox(height: 30),

                  const Text(

                    "Loading Healthcare Intelligence...",

                    style: TextStyle(

                      color: Colors.white70,

                      fontSize: 15,

                    ),

                  ),

                ],

              ),

            ),

          ],

        ),

      ),

    );
  }

}

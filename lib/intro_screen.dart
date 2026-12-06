
import 'package:flutter/material.dart';
import 'home_page.dart';

class IntroScreen extends StatefulWidget {
  const IntroScreen({super.key});

  @override
  State<IntroScreen> createState() => _IntroScreenState();
}

class _IntroScreenState extends State<IntroScreen> {

  bool showRiot = false;
bool showValorant = false;


  @override
  void initState() {
    super.initState();

    //////////////// Logo Animation ///////////

    Future.delayed(const Duration(milliseconds: 500), () {
    if (!mounted) return;

    setState(() {
      showRiot = true;
    });
  });

//////////////// Show Valorant Logo ////////////////////

  Future.delayed(const Duration(milliseconds: 2200), () {
    if (!mounted) return;

    setState(() {
      showValorant = true;
    });
  });

//////////////// Navigate to Agents Page ////////////////////

  Future.delayed(const Duration(seconds: 5), () {
    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const HomePage(),
      ),
    );
  });
}

///////////////////////--------------------------------------------------------/////////
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            //////////////// Riot Games Logo ////////////////////

            AnimatedOpacity(
              opacity: showRiot ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 1200),

              child: Image.asset(
                'assets/images/riot_logo.png',
                width: 220,
              ),
            ),

            const SizedBox(height: 40),

            //////////////// Valorant Logo ////////////////////

            AnimatedOpacity(
              opacity: showValorant ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 1500),

              child: Image.asset(
                'assets/images/valorant_logo.jpg',
                width: 250,
              ),
            ),

          ],
        ),
      ),
    );
  }
}



    

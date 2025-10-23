import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:clock_app/Pages/watchList.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    await Future.delayed(const Duration(seconds: 3));
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const WatchList(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          fit: StackFit.expand,
          children: [
            Container(
              color: const Color.fromARGB(255, 250, 250, 250),
            ),
            Padding(
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).size.height / 4,
                left: MediaQuery.of(context).size.height / 13,
                right: MediaQuery.of(context).size.height / 13,
              ),
              child: Column(
                children: [
                  SizedBox(
                    height: 200,
                    child: Lottie.asset(
                      'assets/A.json',
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(
                    child: Image.asset("assets/text.png"),
                  ),
                ],
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(
                        Color(0xFF5C82FF),
                      ),
                    ),
                    SizedBox(
                      height: MediaQuery.of(context).size.height / 50,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Made By HEKA",
                        style: TextStyle(
                          fontSize: MediaQuery.of(context).size.width / 27,
                          fontWeight: FontWeight.bold,
                          color: const Color.fromARGB(255, 30, 30, 30),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TrackMe',
      home: const MyHomePage(),
      theme: ThemeData(textTheme: GoogleFonts.ubuntuTextTheme()),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final h = MediaQuery.sizeOf(context).height;
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color.fromARGB(208, 255, 213, 0),
                  Colors.white,
                  Colors.white,
                  Colors.white,
                ],
                begin: AlignmentGeometry.topCenter,
                end: AlignmentGeometry.bottomCenter,
              ),
            ),
            width: w,
            height: h,
            child: Column(
              children: [
                SizedBox(height: h * 0.1),
                SizedBox(
                  width: w * 0.7,
                  child: Image.asset("assets/Branding.png"),
                ),
                SizedBox(height: 20),
                SizedBox(
                  width: w * .7,
                  child: TextField(
                    decoration: InputDecoration(
                      hint: Text("Choose your destination!"),
                      border: OutlineInputBorder(),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: const Color.fromARGB(255, 206, 32, 19),
                          width: 2.0,
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 30),
                Container(
                  width: w*.9,
                  alignment: Alignment.centerLeft,
                  child: Text("Previous Journies: ",style: TextStyle(color: const Color.fromARGB(255, 206, 32, 19),),),
                ),
                
              ],
            ),
          ),
        ),
      ),
    );
  }
}

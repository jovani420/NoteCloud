import 'package:flutter/material.dart';
import 'package:login/screens/screen_login.dart';
import 'package:login/services/google_auth.dart';

class ScreenAccount extends StatefulWidget {
  const ScreenAccount({super.key});

  @override
  State<ScreenAccount> createState() => _ScreenAccountState();
}

class _ScreenAccountState extends State<ScreenAccount> {
  final googleAuth = GoogleAuth();

  Future<void> _cerrarSeccion() async {
    try {
      bool seccion = await googleAuth.googleSignOut();
      if (seccion == true) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => ScreenLogin()),
        );
      }
    } catch (e) {
      print("Ocurrio un problema $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Align(
        alignment: Alignment.bottomCenter,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 40),
          child: GestureDetector(
            onTap: () async {
              await _cerrarSeccion();
            },
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                color: Color.fromRGBO(255, 67, 42, 1),
                boxShadow: [
                  BoxShadow(
                    color: Color(0x3F000000),
                    blurRadius: 26,
                    offset: Offset(0, 4),
                    spreadRadius: 0,
                  ),
                ],
                borderRadius: BorderRadius.circular(32),
              ),
              child: Center(
                child: Text(
                  "Cerrar sección",
                  style: TextStyle(
                    fontFamily: "poppins_medium",
                    fontSize: 14,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

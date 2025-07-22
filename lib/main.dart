import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:login/firebase_options.dart';
import 'package:login/screens/screen_main.dart';
import 'package:login/screens/screen_register_acount.dart';
import 'package:login/services/google_auth.dart';

void main() async {
  runApp(const MainApp());
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  @override
  void initState() {
    super.initState();
  }

  final _globalKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> liberarEspacio() async {
    await Future.delayed(Duration(seconds: 2));
    _globalKey.currentState!.reset();
  }
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Center(
          child: SingleChildScrollView(
            child: SizedBox(
              width: 320,
              height: 800,
              child: Column(
                children: [
                  SizedBox(
                    height: 121,
                    width: 316,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Inicio",
                          textAlign: TextAlign.start,
                          style: TextStyle(
                            fontSize: 30,
                            fontFamily: "poppins_medium",
                          ),
                        ),
                        SizedBox(height: 20),
                        Text(
                          "Si tu no tienes una cuenta aún",
                          style: TextStyle(
                            fontSize: 16,
                            fontFamily: "poppins_regular",
                          ),
                        ),
                        Row(
                          children: [
                            Text(
                              "Puedes",
                              style: TextStyle(
                                fontSize: 16,
                                fontFamily: "poppins_regular",
                              ),
                            ),
                            SizedBox(width: 15),

                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        ScreenRegisterAcount(),
                                  ),
                                );
                              },
                              child: Text(
                                "Registrarte aqui!",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Color.fromRGBO(255, 67, 42, 1),
                                  fontFamily: "poppins_semi_bold",
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 15),
                  SizedBox(
                    height: 400,
                    width: 320,
                    child: Form(
                      key: _globalKey,
                      child: Column(
                        children: [
                          TextFormField(
                            controller: emailController,
                            decoration: InputDecoration(
                              prefixIcon: Icon(Icons.email),
                              focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color.fromRGBO(255, 67, 42, 1),
                                ),
                              ),
                              floatingLabelAlignment:
                                  FloatingLabelAlignment.start,
                              hintText: "Ingrese su email",
                              hintStyle: TextStyle(
                                fontFamily: "poppins_regular",
                                fontSize: 16,
                              ),
                            ),
                            validator: (email) {
                              if (email == null || email.isEmpty) {
                                return "El campo está vacio";
                              } else if (!RegExp(
                                r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$',
                              ).hasMatch(email)) {
                                return "Ingrese un correo válido";
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 40),
                          TextFormField(
                            controller: passwordController,
                            obscureText: true,
                            decoration: InputDecoration(
                              prefixIcon: Icon(Icons.lock),
                              hintText: "Ingrese su contraseña",
                              hintStyle: TextStyle(
                                fontFamily: "poppins_regular",
                                fontSize: 16,
                              ),
                              focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(
                                  color: Color.fromRGBO(255, 67, 42, 1),
                                ),
                              ),
                            ),
                            validator: (password) {
                              if (password == null || password == "") {
                                return "El campo está vacio";
                              } else if (password.toString().length <= 6) {
                                return "Debe ser mayor a 6 caracteres";
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 80),
                          GestureDetector(
                            onTap: () {
                              if (_globalKey.currentState!.validate()) {}
                              liberarEspacio();
                            },
                            child: Container(
                              width: 318.52,
                              height: 53,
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
                                  "Acceder",
                                  style: TextStyle(
                                    fontFamily: "poppins_medium",
                                    fontSize: 17,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 50),
                          Text(
                            "O continuar con",
                            style: TextStyle(
                              fontFamily: "poppins_medium",
                              color: Color.fromRGBO(181, 181, 181, 1),
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 20),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 90),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                GestureDetector(
                                  child: Image.asset(
                                    "assets/images/Facebook.png",
                                  ),
                                ),
                                GestureDetector(
                                  child: Image.asset("assets/images/apple.png"),
                                ),
                                GestureDetector(
                                  onTap: () async {
                                    bool result = await GoogleAuth()
                                        .signInWithGoogle();

                                    if (result) {
                                      Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => ScreenMain(),
                                        ),
                                      );
                                    }
                                  },
                                  child: Image.asset(
                                    "assets/images/google.png",
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

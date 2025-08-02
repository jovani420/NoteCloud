import 'package:flutter/material.dart';
import 'package:login/screens/screen_login.dart';
import 'package:login/services/email_auth.dart';

class ScreenRegisterAcount extends StatefulWidget {
  const ScreenRegisterAcount({super.key});

  @override
  State<ScreenRegisterAcount> createState() => _ScreenRegisterAcountState();
}

class _ScreenRegisterAcountState extends State<ScreenRegisterAcount> {
  final _globalKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  bool _passwordVisible = false;
  bool _confirmPasswordVisible = false;
  String? errorMessage;
  bool endClean = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: SafeArea(
          minimum: EdgeInsets.only(top: 100),
     
            child: SingleChildScrollView(
              child: SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40.0),
                      child: SizedBox(
                        width: double.infinity,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Registrarse",
                              style: TextStyle(
                                fontFamily: "poppins_medium",
                                fontSize: 30,
                              ),
                            ),
                            SizedBox(height: 20),
                            Text(
                              "Si te encuntras ya registrado",
                              style: TextStyle(
                                fontFamily: "poppins_Regular",
                                fontSize: 16,
                              ),
                            ),
                            Row(
                              children: [
                                Text(
                                  "Tu puedes ",
                                  style: TextStyle(
                                    fontFamily: "poppins_Regular",
                                    fontSize: 16,
                                  ),
                                ),
                                SizedBox(width: 7),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => ScreenLogin(),
                                      ),
                                    );
                                  },
                                  child: Text(
                                    "Iniciar sección",
                                    style: TextStyle(
                                      fontFamily: "poppins_semi_bold",
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: Color.fromRGBO(255, 67, 42, 1),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: 15),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40.0),
                      child: SizedBox(
                        width: double.infinity,
                        child: Form(
                          key: _globalKey,
                          child: Column(
                            children: [
                              TextFormField(
                                controller: emailController,
                                decoration: InputDecoration(
                                  prefixIcon: Icon(Icons.email),
                                  hintText: "Ingrese su correo",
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
                                controller: nameController,
                                decoration: InputDecoration(
                                  hintText: "Ingrese su nombre usuario",
                                  hintStyle: TextStyle(
                                    fontFamily: "poppins_regular",
                                    fontSize: 16,
                                  ),
                                  prefixIcon: Icon(Icons.person),
                                  focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Color.fromRGBO(255, 67, 42, 1),
                                    ),
                                  ),
                                ),
                                validator: (user) {
                                  if (user == null || user.isEmpty) {
                                    return "El campo esta vacio";
                                  } else if (user.length <= 6) {
                                    return "Debe contener más 6 caracteres";
                                  } else if (user.length >= 14) {
                                    return "Debe contener menos de 14 caracteres";
                                  }
                                  return null;
                                },
                              ),
                              SizedBox(height: 40),
                              TextFormField(
                                controller: passwordController,
                                obscureText: _passwordVisible ? false : true,
                                decoration: InputDecoration(
                                  prefixIcon: Icon(Icons.lock),
                                  suffixIcon: IconButton(
                                    onPressed: () {
                                      setState(() {
                                        _passwordVisible = !_passwordVisible;
                                      });
                                    },
                                    icon: _passwordVisible
                                        ? Icon(Icons.remove_red_eye)
                                        : Icon(Icons.visibility_off),
                                  ),
                                  focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Color.fromRGBO(255, 67, 42, 1),
                                    ),
                                  ),
                                  hintText: "Ingrese la contraseña",
                                  hintStyle: TextStyle(
                                    fontFamily: "poppins_regular",
                                    fontSize: 16,
                                  ),
                                ),
                                validator: (password) {
                                  if (password == null || password.isEmpty) {
                                    return "El campo está vacio";
                                  } else if (password.length <= 6) {
                                    return "Debe tener más de 6 carSizedBox(height: 15),acteres";
                                  }
                                },
                              ),
                              SizedBox(height: 40),
                              TextFormField(
                                controller: confirmPasswordController,
                                obscureText: _confirmPasswordVisible
                                    ? false
                                    : true,
                                decoration: InputDecoration(
                                  suffixIcon: IconButton(
                                    onPressed: () {
                                      setState(() {
                                        _confirmPasswordVisible =
                                            !_confirmPasswordVisible;
                                      });
                                    },
                                    icon: _confirmPasswordVisible
                                        ? Icon(Icons.remove_red_eye)
                                        : Icon(Icons.visibility_off),
                                  ),
                                  prefixIcon: Icon(Icons.lock),
                                  focusedBorder: UnderlineInputBorder(
                                    borderSide: BorderSide(
                                      color: Color.fromRGBO(255, 67, 42, 1),
                                    ),
                                  ),
                                  hintText: "Vuelva ingresar la contraseña",
                                  hintStyle: TextStyle(
                                    fontFamily: "poppins_regular",
                                    fontSize: 16,
                                  ),
                                ),
                                validator: (password) {
                                  if (password == null || password.isEmpty) {
                                    return "El campo está vacio";
                                  } else if (password.length <= 6) {
                                    return "Debe tener más de 6 caracteres";
                                  }
                                },
                              ),
                              SizedBox(height: 50),
                              GestureDetector(
                                onTap: () async {
                                  if (_globalKey.currentState!.validate()) {
                                    final userCredential = await EmailAuth()
                                        .signUpWithEmailAndPassword(
                                          emailController.text,
                                          passwordController.text,
                                          nameController.text,
                                        );

                                    if (userCredential == null) {
                                      setState(() {
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              'Mensaje usando Builder',
                                            ),
                                          ),
                                        );
                                      });
                                    } else {
                                      Navigator.pushReplacement(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => ScreenLogin(),
                                        ),
                                      );
                                    }
                                  }
                                },
                                child: Container(
                                  height: 53,
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    boxShadow: [
                                      BoxShadow(
                                        color: Color(0x3F000000),
                                        blurRadius: 26,
                                        offset: Offset(0, 4),
                                        spreadRadius: 0,
                                      ),
                                    ],
                                    color: Color.fromRGBO(255, 67, 42, 1),
                                    borderRadius: BorderRadius.circular(32),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "Registrar",
                                      style: TextStyle(
                                        color: Color.fromRGBO(255, 255, 255, 1),
                                        fontSize: 17,
                                        fontFamily: "poppins_medium",
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 25,
                              )
                            ],
                          ),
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

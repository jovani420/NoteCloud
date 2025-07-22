import 'package:flutter/material.dart';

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
      home: Scaffold(
        drawerEnableOpenDragGesture: false,
        appBar: AppBar(),
        body: Center(
          child: SizedBox(
            width: 341,
            height: 800,
            child: Column(
              children: [
                SizedBox(
                  width: 341,
                  height: 121,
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
                          Text(
                            "Iniciar sección",
                            style: TextStyle(
                              fontFamily: "poppins_semi_bold",
                              fontSize: 16,
                              color: Color.fromRGBO(255, 67, 42, 1),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 400,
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
                              "El campo está vacio";
                            } else if (!RegExp(
                              r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,4}$',
                            ).hasMatch(email)) {
                              return "Ingrese un correo válido";
                            }
                            return null;
                          },
                        ),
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
                        TextFormField(
                          controller: passwordController,
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.lock),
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
                              return "Debe tener más de 6 caracteres";
                            }
                          },
                        ),
                        TextFormField(
                          controller: passwordController,
                          decoration: InputDecoration(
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
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

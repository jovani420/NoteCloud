import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:login/screens/screen_camera.dart';
import 'package:login/services/gemini_api.dart';
import 'package:login/services/upload_data.dart';

class ScreenDetailsFood extends StatefulWidget {
  final File? imageFile;
  const ScreenDetailsFood({super.key, required this.imageFile});

  @override
  State<ScreenDetailsFood> createState() => _ScreenDetailsFoodState();
}

class _ScreenDetailsFoodState extends State<ScreenDetailsFood> {
  final geminiApi = GeminiApi();
  final uploadData = DatabaseHelper();
  bool _activeSave = false;

  Future<void> insertarMacronutrientes(
    Map<String, dynamic> datosNutricionales,
  ) async {
    final dbHelper = DatabaseHelper();

    final db = await dbHelper.database;
    await dbHelper.createTableForUser(db);
    final List<Map<String, dynamic>> registros = await dbHelper
        .obtenerRegistros();
    print(registros);

    // Usa un archivo real
    //  final foto =  await dbHelper.getBytesFromImageFile(imageFile!);
    // Insertamos los datos usando la función corregida
    int valor = await dbHelper.insertarDatosNutricionales(datosNutricionales);

    if (valor != -1 && valor > 0) {
      print("Bien por el codigo");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: FutureBuilder<Map<String, dynamic>>(
        // El 'future' es tu función asíncrona
        future: geminiApi.obtenerInfoNutricionalEnJson(widget.imageFile!),
        builder: (context, snapshot) {
          // El 'snapshot' contiene la información del Future
          if (snapshot.connectionState == ConnectionState.waiting) {
            // Muestra un indicador de carga mientras se espera
            return Center(child: const CircularProgressIndicator());
          } else if (snapshot.hasError) {
            // Muestra un mensaje de error si el Future falla
            return Text('Error: ${snapshot.error}');
          } else if (snapshot.hasData) {
            // Si el Future se completa, muestra los datos
            // `snapshot.data` es el Map que la función devolvió
            Map<String, dynamic> datos = snapshot.data!;
            return Stack(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: Stack(
                    children: [
                      Align(
                        alignment: Alignment.topCenter,
                        child: Image.file(
                          widget.imageFile!,
                          height: 350,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      SafeArea(
                        minimum: EdgeInsets.only(top: 50),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20),
                          child: Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.white,
                            ),
                            child: IconButton(
                              onPressed: () {
                                Navigator.pop(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => ScreenCamera(),
                                  ),
                                );
                              },
                              icon: Icon(Icons.arrow_back),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  width: double.infinity,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: double.infinity,
                        height: 300,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 40),
                              child: Row(
                                children: [
                                  Row(
                                    children: [
                                      IconButton(
                                        onPressed: () async {
                                          setState(() {
                                            _activeSave = !_activeSave;
                                          });
                                          datos['time'] = DateTime.now().toIso8601String();
                                          await insertarMacronutrientes(datos);
                                          print(datos);
                                        },
                                        icon: _activeSave
                                            ? Icon(Icons.calendar_month)
                                            : Icon(
                                                Icons.calendar_month_outlined,
                                              ),
                                      ),
                                    ],
                                  ),
                                  Expanded(
                                    child: Text(
                                      '${datos['descripcion']}',
                                      style: const TextStyle(fontSize: 18),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(15),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    children: [
                                      Text('Calorías'),
                                      Text('${datos['calorias']} kcal'),
                                    ],
                                  ),
                                  Column(
                                    children: [
                                      Text('Proteínas'),
                                      Text('${datos['proteinas_g']} g'),
                                    ],
                                  ),
                                  Column(
                                    children: [
                                      Text('Carbohidratos'),
                                      Text('${datos['carbohidratos_g']} g'),
                                    ],
                                  ),
                                  Column(
                                    children: [
                                      Text('Grasas'),
                                      Text('${datos['grasas_g']} g'),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          } else {
            // En cualquier otro caso, muestra un mensaje por defecto
            return const Text('No hay datos disponibles.');
          }
        },
      ),
    );
  }
}

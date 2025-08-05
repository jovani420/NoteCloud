import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:login/services/gemini_api.dart';

class ScreenCamera extends StatefulWidget {
  const ScreenCamera({super.key});

  @override
  State<ScreenCamera> createState() => _ScreenCameraState();
}

class _ScreenCameraState extends State<ScreenCamera> {
  late CameraController cameraController;
  late Future<void> _initializeControllerFuture;
  bool isLoading = false;
  File? _selectedImage;
  final geminiApi = GeminiApi();

  @override
  void initState() {
    super.initState();
    _initializeControllerFuture = _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    final cameras = await availableCameras();
    cameraController = CameraController(cameras.first, ResolutionPreset.high);
    await cameraController.initialize();
  }

  Future<void> _takePicture() async {
    try {
      // 1. Activar el estado de carga
      setState(() {
        isLoading = true;
      });

      // 2. Tomar la foto y obtener un XFile
      final XFile image = await cameraController.takePicture();

      // Convertir XFile a File para la API de Gemini
      final File imageFile = File(image.path);

      // 3. Crear una instancia de la API y enviar la foto

      final Map<String, dynamic> infoNutricional = await geminiApi
          .obtenerInfoNutricionalEnJson(imageFile);

      // 4. Manejar la respuesta
      if (infoNutricional.isNotEmpty) {
        // Mostrar la información en una alerta
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Análisis nutricional'),
            content: Text(
              'Calorías: ${infoNutricional['calorias'] ?? 'N/A'} kcal\n'
              'Proteínas: ${infoNutricional['proteinas_g'] ?? 'N/A'} g\n'
              'Carbohidratos: ${infoNutricional['carbohidratos_g'] ?? 'N/A'} g\n'
              'Grasas: ${infoNutricional['grasas_g'] ?? 'N/A'} g\n'
              'Descripción: ${infoNutricional['descripcion'] ?? 'N/A'}',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cerrar'),
              ),
            ],
          ),
        );
      } else {
        // Manejar el caso de que la respuesta esté vacía
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Error'),
            content: const Text(
              'No se pudo obtener la información nutricional. Por favor, intente de nuevo.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cerrar'),
              ),
            ],
          ),
        );
      }
    } on CameraException catch (e) {
      print('Error de cámara: $e');
    } catch (e) {
      print('Error al procesar la imagen con Gemini: $e');
    } finally {
      // 5. Desactivar el estado de carga
      setState(() {
        isLoading = false;
      });
    }
  }


  Future<void> _pickImageFromGallery() async {
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (pickedFile != null) {
      setState(() {
        _selectedImage = File(pickedFile.path);
      });
    }
     final Map<String, dynamic> infoNutricional = await geminiApi
        .obtenerInfoNutricionalEnJson(_selectedImage!);

    // 4. Manejar la respuesta
    if (infoNutricional.isNotEmpty) {
      // Mostrar la información en una alerta
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Análisis nutricional'),
          content: Text(
            'Calorías: ${infoNutricional['calorias'] ?? 'N/A'} kcal\n'
            'Proteínas: ${infoNutricional['proteinas_g'] ?? 'N/A'} g\n'
            'Carbohidratos: ${infoNutricional['carbohidratos_g'] ?? 'N/A'} g\n'
            'Grasas: ${infoNutricional['grasas_g'] ?? 'N/A'} g\n'
            'Descripción: ${infoNutricional['descripcion'] ?? 'N/A'}',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cerrar'),
            ),
          ],
        ),
      );
    } else {
      // Manejar el caso de que la respuesta esté vacía
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text('Error'),
          content: const Text(
            'No se pudo obtener la información nutricional. Por favor, intente de nuevo.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cerrar'),
            ),
          ],
        ),
      );
    }
  }

  @override
  void dispose() {
    cameraController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder<void>(
        future: _initializeControllerFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            return Stack(
              children: <Widget>[
                Positioned.fill(child: CameraPreview(cameraController)),
                SafeArea(
                  minimum: const EdgeInsets.only(top: 50),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: SizedBox(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.white,
                            ),
                            child: Icon(Icons.arrow_back_ios),
                          ),
                          Text(
                            "Analizando alimento",
                            style: TextStyle(
                              fontFamily: "poppins_medium",
                              fontSize: 16,
                            ),
                          ),
                          Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: Colors.white,
                            ),
                            child: Icon(Icons.settings),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: FloatingActionButton(
                      onPressed: () async {
                        // Lógica para tomar una foto.
                        await _takePicture();
                      },
                      child: Icon(Icons.camera_alt),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.bottomRight,
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: GestureDetector(
                      onTap: () {
                        _pickImageFromGallery();
                      },
                      child: Container(
                        decoration: BoxDecoration(color: Colors.white),
                        width: 50,
                        height: 50,
                        child: _selectedImage != null
                            ? Image.file(_selectedImage!, fit: BoxFit.cover)
                            : Icon(Icons.image),
                      ),
                    ),
                  ),
                ),
              ],
            );
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}

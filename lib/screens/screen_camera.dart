import 'dart:io';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:login/screens/screen_details_food.dart';
import 'package:login/services/gemini_api.dart';
import 'package:login/utils/last_galery.dart';

class ScreenCamera extends StatefulWidget {
  const ScreenCamera({super.key});

  @override
  State<ScreenCamera> createState() => _ScreenCameraState();
}

class _ScreenCameraState extends State<ScreenCamera> {
  late CameraController cameraController;
  late Future<void> _initializeControllerFuture;
  String? urlImage;

  bool isLoading = false;
  File? _selectedImage;
  File? _lastImage;
  final geminiApi = GeminiApi();
  final lastGalery = GalleryService();

  @override
  void initState() {
    super.initState();
    _recibLastPhoto();
    _initializeControllerFuture = _initializeCamera();
  }

  Future<void> _recibLastPhoto() async {
   _lastImage = await lastGalery.getLastImageFromGallery();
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
      _selectedImage = File(image.path);

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ScreenDetailsFood(imageFile: _selectedImage!),
        ),
      );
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
    //Acede a galeria y almacena fotografia de la misma
    final pickedFile = await ImagePicker().pickImage(
      source: ImageSource.gallery,
    );
    if (pickedFile != null) {
      //La fotografia de convierte de xfile a file
      setState(() {
        _selectedImage = File(pickedFile.path);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ScreenDetailsFood(imageFile: _selectedImage!),
          ),
        );
      });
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
                          GestureDetector(
                            onTap: () {},
                            child: Container(
                              height: 50,
                              width: 50,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                color: Colors.white,
                              ),
                              child: Icon(Icons.arrow_back_ios),
                            ),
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
                    child: GestureDetector(
                      onTap: () async {
                        await _takePicture();
                      },
                      child: Container(
                        height: 50,
                        width: 50,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          color: Colors.white,
                        ),
                        child: Icon(Icons.camera, size: 45, color: Colors.grey),
                      ),
                    ),
                  ),
                ),

                Align(
                  alignment: Alignment.bottomRight,
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: GestureDetector(
                      onTap: () async {
                        await _pickImageFromGallery();
                      },
                      child: Container(
                        decoration: BoxDecoration(color: Colors.white),
                        width: 50,
                        height: 50,
                        child: _lastImage != null
                            ? Image.file(_lastImage!, fit: BoxFit.cover)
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

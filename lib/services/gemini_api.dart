import 'dart:convert';
import 'dart:io';

import 'package:google_generative_ai/google_generative_ai.dart';

class GeminiApi {
  final model = GenerativeModel(
    model: "gemini-2.0-flash",
    apiKey: "AIzaSyDWHt8Re5oYWPCygFmUnJGmzWAvLKuvOUs",
  );

  Future<Map<String, dynamic>> obtenerInfoNutricionalEnJson(File imagen) async {
    try {
      final bytes = await imagen.readAsBytes();
      final prompt = """
Describe el contenido nutricional del alimento en esta imagen en formato JSON. Incluye las siguientes claves:
- calorias (con el valor numérico)
- proteinas_g (gramos de proteína)
- carbohidratos_g (gramos de carbohidratos)
- grasas_g (gramos de grasas)
- descripcion (una breve descripción textual)

Ejemplo de formato:
```json
{
  "calorias": 350,
  "proteinas_g": 20,
  "carbohidratos_g": 45,
  "grasas_g": 10,
  "descripcion": "Un plato de pollo a la parrilla con arroz y verduras."
}
""";

      final content = [
        Content.multi([TextPart(prompt), DataPart('image/jpeg', bytes)]),
      ];

      final response = await model.generateContent(content);
      final jsonString = response.text ?? '{}';
      final cleanedJsonString = jsonString
          .replaceAll('```json', '')
          .replaceAll('```', '')
          .trim();
      return json.decode(cleanedJsonString);
    } catch (e) {
      print('Ocurrió un error al decodificar o en la API: $e');
      return {};
    }
  }
}

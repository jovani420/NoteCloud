import 'dart:io';
import 'package:photo_manager/photo_manager.dart';
import 'package:permission_handler/permission_handler.dart';

class GalleryService {
  Future<File?> getLastImageFromGallery() async {
    // 1. Solicitar permisos de la galería.
    final PermissionState status = await PhotoManager.requestPermissionExtend();

    // 2. Verificar si los permisos fueron concedidos.
    if (status.isAuth || status.hasAccess) {
      try {
        // 3. Obtener la lista de álbumes (carpetas) de activos.
        final List<AssetPathEntity> albums =
            await PhotoManager.getAssetPathList(onlyAll: true);

        if (albums.isNotEmpty) {
          // 4. Seleccionar el álbum "All" (todos los activos)
          final AssetPathEntity recentAlbum = albums.first;

          // 5. Obtener la primera foto (la más reciente) de ese álbum.
          final List<AssetEntity> recentAssets =
              await recentAlbum.getAssetListPaged(
            page: 0,
            size: 1, // Solo necesitamos el primer elemento.
          );

          if (recentAssets.isNotEmpty) {
            final AssetEntity latestAsset = recentAssets.first;
            // 6. Obtener el archivo de la foto.
            final File? file = await latestAsset.file;
            return file;
          }
        }
      } catch (e) {
        print('Error al obtener la última imagen: $e');
      }
    } else {
      // Manejar el caso de que los permisos no sean concedidos.
      print('Permisos de galería no concedidos.');
    }
    return null; // Retorna null si no se puede obtener la imagen.
  }
}
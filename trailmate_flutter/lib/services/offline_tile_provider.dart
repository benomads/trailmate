import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_cancellable_tile_provider/flutter_map_cancellable_tile_provider.dart';

class OfflineTileProvider extends TileProvider {
  final String tilesDir;

  OfflineTileProvider(this.tilesDir);

  @override
  ImageProvider getImage(TileCoordinates coordinates, TileLayer options) {
    if (kIsWeb) {
      return CancellableNetworkTileProvider().getImage(coordinates, options);
    }

    final path =
        '$tilesDir/${coordinates.z}_${coordinates.x}_${coordinates.y}.png';
    final file = File(path);

    if (file.existsSync()) {
      return FileImage(file);
    }

    return CancellableNetworkTileProvider().getImage(coordinates, options);
  }
}

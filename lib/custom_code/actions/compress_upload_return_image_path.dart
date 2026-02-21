// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:typed_data';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:firebase_storage/firebase_storage.dart';
import '/flutter_flow/upload_data.dart';

Future<String> compressUploadReturnImagePath(FFUploadedFile file) async {
  try {
    final Uint8List? bytes = file.bytes;
    if (bytes == null || bytes.isEmpty) {
      throw Exception('NO_BYTES: Selected file has no bytes.');
    }

    final Uint8List compressed = await FlutterImageCompress.compressWithList(
      bytes,
      quality: 70,
      minWidth: 1080,
      minHeight: 1080,
      format: CompressFormat.jpeg,
    );

    final String rawName = (file.name ?? '').trim();
    final String baseName = rawName.isNotEmpty
        ? rawName
        : 'image_${DateTime.now().millisecondsSinceEpoch}';

    final String lower = baseName.toLowerCase();
    final String fileName = (lower.endsWith('.jpg') || lower.endsWith('.jpeg'))
        ? baseName
        : '$baseName.jpg';

    final String objectPath =
        'uploads/${DateTime.now().millisecondsSinceEpoch}_$fileName';

    debugPrint('UPLOAD_START: $objectPath  bytes=${compressed.length}');

    final ref = FirebaseStorage.instance.ref().child(objectPath);

    final TaskSnapshot snap = await ref.putData(
      compressed,
      SettableMetadata(
        contentType: 'image/jpeg',
        cacheControl: 'public,max-age=31536000',
      ),
    );

    debugPrint('UPLOAD_DONE: state=${snap.state}');

    final url = await ref.getDownloadURL();
    debugPrint('URL: $url');

    return url;
  } catch (e) {
    debugPrint('CUSTOM_ACTION_ERROR: $e');
    throw Exception('UPLOAD_FAILED: $e');
  }
}

import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

Future<ui.Image?> loadImage(ImageProvider image) async {
  final Completer<ui.Image?> completer = Completer<ui.Image?>();
  ImageStream? stream;
  ImageStreamListener? listener;
  listener = ImageStreamListener(
    (ImageInfo info, bool synchronousCall) {
      completer.complete(info.image);
      if (stream != null && listener != null) {
        stream.removeListener(listener);
      }
    },
    onError: (Object exception, StackTrace? stackTrace) {
      completer.complete(null);
      print("loadImage onError: $exception");
      if (stream != null && listener != null) {
        stream.removeListener(listener);
      }
    },
  );
  stream = image.resolve(const ImageConfiguration());
  stream.addListener(listener);
  return completer.future;
}

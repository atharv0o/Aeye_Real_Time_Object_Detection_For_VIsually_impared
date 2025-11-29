import 'dart:typed_data';

import '../models/detected_object/detected_object_dm.dart';

typedef AnalyseImageCallback = ({
  Uint8List? imageBytes,
  List<DetectedObjectDm> detectedObjects
});

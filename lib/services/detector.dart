import 'dart:async';
import 'dart:isolate';
import 'dart:math';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart' hide Image;
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:image/image.dart';
import '../models/detected_object/detected_object_dm.dart';
import 'tensorflow_service.dart';
import '../utils/image_utils.dart';
import '../utils/tensorflow_helper.dart';
import '../values/enumerations.dart';
import 'package:tflite_flutter/tflite_flutter.dart';

/// A command sent between [Detector] and [_DetectorServer].
class _Command {
  const _Command(this.processType, {this.args});

  final TensorflowProcessType processType;
  final List<Object>? args;
}

/// Detector handles object detection and TTS announcements.
class Detector {
  Detector._(this._isolate, this._interpreter, this._labels);

  final Isolate _isolate;
  late final Interpreter _interpreter;
  late final List<String> _labels;

  late final SendPort _sendPort;
  bool _isReady = false;

  // Stream for sending results back to UI
  final StreamController<List<DetectedObjectDm>> _resultsStreamController =
      StreamController<List<DetectedObjectDm>>();

  Stream<List<DetectedObjectDm>> get resultsStream =>
      _resultsStreamController.stream;

  // 🔊 Text-to-Speech
  final FlutterTts _tts = FlutterTts();
  String? _lastSpokenObject;
  DateTime? _lastSpokenTime;

  /// Launch the server on a background isolate..
  static Future<Detector> start() async {
    final ReceivePort receivePort = ReceivePort();
    final Isolate isolate =
        await Isolate.spawn(_DetectorServer._run, receivePort.sendPort);

    final Detector result = Detector._(
      isolate,
      TensorflowService.ssdMobileNet.interpreter,
      TensorflowService.ssdMobileNet.labels,
    );

    receivePort.listen((message) {
      result._handleCommand(message as _Command);
    });

    await result._setupTTS();
    return result;
  }

  /// Setup TTS voice settings
  Future<void> _setupTTS() async {
    await _tts.setLanguage("en-IN");
    await _tts.setPitch(1.0);
    await _tts.setSpeechRate(0.5);
  }

  /// Speak text
  Future<void> _speak(String text) async {
    await _tts.stop();
    await _tts.speak(text);
  }

  /// Starts CameraImage processing
  void processFrame(CameraImage cameraImage) {
    if (_isReady) {
      _sendPort.send(
        _Command(TensorflowProcessType.detect, args: [cameraImage]),
      );
    }
  }

  /// Handle messages from isolate
  void _handleCommand(_Command command) {
    switch (command.processType) {
      case TensorflowProcessType.init:
        _sendPort = command.args?[0] as SendPort;
        RootIsolateToken rootIsolateToken = RootIsolateToken.instance!;
        _sendPort.send(_Command(TensorflowProcessType.init, args: [
          rootIsolateToken,
          _interpreter.address,
          _labels,
        ]));
        break;

      case TensorflowProcessType.ready:
        _isReady = true;
        break;

      case TensorflowProcessType.busy:
        _isReady = false;
        break;

      case TensorflowProcessType.result:
        _isReady = true;
        if (!_resultsStreamController.isClosed) {
          final List<DetectedObjectDm> results =
              command.args?[0] as List<DetectedObjectDm>;
          _resultsStreamController.add(results);
          _announceDetections(results);
        }
        break;

      default:
        debugPrint('Detector unrecognized command: ${command.processType}');
    }
  }

  /// 🔊 Announce detected objects with distance
  void _announceDetections(List<DetectedObjectDm> detections) {
    for (var detection in detections) {
      final label = detection.label;
      final distance = _estimateDistance(detection);

      DateTime now = DateTime.now();
      if (_lastSpokenObject != label ||
          now.difference(_lastSpokenTime ?? now).inSeconds > 3) {
        _speak("$label detected at ${distance.toStringAsFixed(1)} meters");
        _lastSpokenObject = label;
        _lastSpokenTime = now;
      }
    }
  }

  /// Estimate distance (simple heuristic using bounding box height)
  double _estimateDistance(DetectedObjectDm obj) {
    // Use normalized height based on the model-compatible image size
    // `location` is in pixel space of AppConstants.ssdCompatibleImage{Width,Height}
    // Convert to relative by dividing by compatible image height (300) indirectly via render height ratio
    final bboxHeight = obj.location.height; // pixels in model input space
    // Normalize to [0,1] using known compatible image height to avoid importing constants here
    // Assume compatible height is ~300. Using 300 keeps consistent with SSD MobileNet configs in project
    const compatibleHeight = 300.0;
    final relativeHeight = (bboxHeight / compatibleHeight).clamp(0.0, 1.0);
    final distanceMeters = 2.0 / max(relativeHeight, 0.1);
    return distanceMeters.clamp(0.3, 5.0);
  }

  /// Stop the detector and isolate
  void stop() {
    _resultsStreamController.close();
    _isolate.kill();
  }
}

/// The portion of the [Detector] that runs on the background isolate.
class _DetectorServer {
  _DetectorServer(this._sendPort);

  Interpreter? _interpreter;
  List<String>? _labels;
  final SendPort _sendPort;

  static void _run(SendPort sendPort) {
    ReceivePort receivePort = ReceivePort();
    final _DetectorServer server = _DetectorServer(sendPort);
    receivePort.listen((message) async {
      final _Command command = message as _Command;
      await server._handleCommand(command);
    });
    sendPort.send(
        _Command(TensorflowProcessType.init, args: [receivePort.sendPort]));
  }

  Future<void> _handleCommand(_Command command) async {
    switch (command.processType) {
      case TensorflowProcessType.init:
        RootIsolateToken rootIsolateToken =
            command.args?[0] as RootIsolateToken;
        BackgroundIsolateBinaryMessenger.ensureInitialized(rootIsolateToken);
        _interpreter = Interpreter.fromAddress(command.args?[1] as int);
        _labels = command.args?[2] as List<String>;
        _sendPort.send(const _Command(TensorflowProcessType.ready));
        break;

      case TensorflowProcessType.detect:
        _sendPort.send(const _Command(TensorflowProcessType.busy));
        _convertCameraImage(command.args?[0] as CameraImage);
        break;

      default:
        debugPrint(
            '_DetectorService unrecognized command ${command.processType}');
    }
  }

  void _convertCameraImage(CameraImage cameraImage) {
    final image = ImageUtils.convertCameraImageToImage(cameraImage);
    if (image == null) return;
    final results = _analyseImageCamera(image);
    _sendPort.send(_Command(TensorflowProcessType.result, args: [results]));
  }

  List<DetectedObjectDm> _analyseImageCamera(Image image) {
    if (_interpreter == null) return [];
    return TensorflowHelper.analyseImage(
      image,
      interpreter: _interpreter!,
      label: _labels ?? [],
      drawObjectOnImage: false,
      returnDetectedImage: false,
    ).detectedObjects;
  }
}

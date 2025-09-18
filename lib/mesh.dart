import 'dart:convert';
import 'package:flutter/services.dart';

class Mesh {
  static const MethodChannel _channel = MethodChannel('mesh_channel');
  static const EventChannel _events = EventChannel('mesh_events');

  static Future<void> init() async {
    await _channel.invokeMethod('init');
  }

  static Future<void> send(String msg) async {
    await _channel.invokeMethod('send', {'msg': msg});
  }

  static Stream<Map<String, String>> get messages {
    return _events.receiveBroadcastStream().map((event) {
      try {
        final decoded = json.decode(event.toString());
        return {
          "msg": decoded['msg'] ?? '',
          "sender": decoded['sender'] ?? 'Unknown',
        };
      } catch (_) {
        return {"msg": event.toString(), "sender": "Unknown"};
      }
    });
  }
}

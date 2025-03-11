// lib/src/core/network/socket/socket_client.dart
import 'dart:async';
import 'dart:developer';

import 'package:aman_mobile/src/core/network/api_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

class SocketClient {
  io.Socket? _socket;
  final String _baseUrl = ApiConstants.socketBaseUrl;

  // Stream specifically for totalPointUpdate events
  final _pointsUpdateController = StreamController.broadcast();
  Stream get pointsUpdateStream => _pointsUpdateController.stream;

  Future<void> connect() async {
    SharedPreferences sf = await SharedPreferences.getInstance();
    final accessToken = sf.getString('USER_TOKEN') ?? '';
    log('AccessToken: $accessToken');
    try {
      _socket = io.io(
          _baseUrl,
          io.OptionBuilder()
              .setTransports(['websocket'])
              .disableAutoConnect()
              .disableReconnection()
              // .enableAutoConnect()
              .setExtraHeaders({'auth': accessToken})
              .build());

      if (_socket!.connected) {
        _socket!.disconnect();
      }
      _socket!.connect();

      _socket!.onConnect((_) {
        log('Socket connected');
      });

      _socket!.onDisconnect((_) {
        log('Socket disconnected');
      });

      // Listen specifically for totalPointUpdate event
      _socket!.on('totalPointUpdate', (data) {
        log('Data: $data');
        _pointsUpdateController.add(data);
      });

      _socket!.onError((error) {
        log('Socket error: $error');
      });
    } catch (e) {
      log('Failed to connect: $e');
    }
  }

  Future<void> disconnect() async {
    if (_socket != null) {
      // _socket!.off('totalPointUpdate');
      _socket!.disconnect();
      _socket = null;
    }
  }

  void dispose() {
    log('Dispose Working');
    disconnect();
    _pointsUpdateController.close();
  }

  bool get isConnected => _socket?.connected ?? false;
}

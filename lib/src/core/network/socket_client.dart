// lib/src/core/network/socket/socket_client.dart
import 'dart:async';
import 'dart:developer';

import 'package:aman_mobile/src/core/network/network_constants.dart';
import 'package:socket_io_client/socket_io_client.dart' as io;

class SocketClient {
  io.Socket? _socket;
  final String _baseUrl = NetworkConstants.socketBaseUrl;

  // Stream specifically for totalPointUpdate events
  final _pointsUpdateController = StreamController.broadcast();
  Stream get pointsUpdateStream => _pointsUpdateController.stream;

  Future<void> connect(String accessToken) async {
    log('Connecting... socket $_baseUrl $accessToken');
    try {
      //  <String, dynamic>{
      //   'transports': ['websocket'],
      //   'autoConnect': true,
      //   'auth': accessToken,
      // }
      _socket = io.io(
          _baseUrl,
          io.OptionBuilder()
              .setTransports(['websocket'])
              .disableAutoConnect()
              .setExtraHeaders({'auth': accessToken})
              // .setAuth({'auth': accessToken})
              .build());

      _socket!.connect();

      _socket!.onConnect((_) {
        log('Socket connected');
      });

      _socket!.onDisconnect((_) {
        log('Socket disconnected');
      });

      // Listen specifically for totalPointUpdate event
      _socket!.on('totalPointUpdate', (data) {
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
      _socket!.off('totalPointUpdate');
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

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'package:socket_io_client/socket_io_client.dart' as IO;
import '../../const/api_const.dart';

class SocketServiceController extends GetxController {
  late IO.Socket socket;

  @override
  void onInit() {
    super.onInit();
    initializeSocket();
  }

  void initializeSocket() {
    debugPrint('Initializing socket');
    socket = IO.io(ApiConst.baseUrl, <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': true,
    });

    socket.connect();
    socket.onConnect((_) {
      debugPrint('connect');
    });
  }

  @override
  void onClose() {
    socket.dispose();
    super.onClose();
  }
}

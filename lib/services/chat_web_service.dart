import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:web_socket_client/web_socket_client.dart';

class ChatWebService {
  static final _instance = ChatWebService._internal();
  WebSocket? _socket;

  factory ChatWebService() => _instance;

  ChatWebService._internal();
  final _searchResultController = StreamController<Map<String, dynamic>>.broadcast();
  final _contentController = StreamController<Map<String, dynamic>>.broadcast();

  Stream<Map<String, dynamic>> get searchResultStream =>
      _searchResultController.stream;
  Stream<Map<String, dynamic>> get contentStream => _contentController.stream;
  late String _socketUrl;

  void connect() {
    if (kIsWeb) {
      // Flutter Web
      _socketUrl = "ws://localhost:8000/ws/chat";
    } else {
      // Android / iOS
      _socketUrl = "ws://192.168.1.44:8000/ws/chat";
    }
    _socket = WebSocket(
        // Uri.parse("ws://localhost:8000/ws/chat")
      // Uri.parse("ws://192.168.1.44:8000/ws/chat"),
      Uri.parse(_socketUrl),
    );

    _socket!.messages.listen((message) {
      final data = json.decode(message);
      if (data['type'] == 'search_result') {
        _searchResultController.add(data);
      } else if (data['type'] == 'content') {
        _contentController.add(data);
      }
    });
  }

  void chat(String query) {
    print(query);
    print(_socket);
    _socket!.send(json.encode({'query': query}));
  }

  void dispose() {
    _socket?.close();
    _searchResultController.close();
    _contentController.close();
  }

}
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

void main() {
  runApp(MaterialApp(home: LlamaChatScreen()));
}

class LlamaChatScreen extends StatefulWidget {
  @override
  _LlamaChatScreenState createState() => _LlamaChatScreenState();
}

class _LlamaChatScreenState extends State<LlamaChatScreen> {
  late IO.Socket socket;
  final TextEditingController _controller =
      TextEditingController(text: 'write hello world in python');
  List<String> messages = [];

  @override
  void initState() {
    super.initState();
    _initializeSocket();
  }

  void _initializeSocket() {
    socket = IO.io('https://insocloud.com/llama', <String, dynamic>{
      'transports': ['websocket'],
      'autoConnect': false,
    });

    socket.connect();

    socket.onConnect((_) {
      print('Connected to Llama namespace');
    });

    socket.on('response_chunk_received', (data) {
      // print('response_chunk_received: $data');
      print(jsonDecode(data['chunk'])['response']);
      // try {
      //   final chunk = ResponseWrapper.fromJson(data);
      // } on Exception {
      //   print('e');
      // }
      // print(data.runtimeType);
      // final jsonData = Map<String, dynamic>.from(data);
      // final chunkData = jsonData['chunk'];
      // final msg = chunkData?['response'];
      // if (msg != null) setState(() => messages.add('$msg'));
    });

    socket.on('response_received', (data) {
      print('response_received: $data');
      // setState(() {
      //   messages.add(data.toString());
      // });
    });

    socket.onDisconnect((_) {
      print('Disconnected from Llama namespace');
    });
  }

  void _sendMessage() {
    if (_controller.text.isNotEmpty) {
      String prompt = _controller.text;
      socket.emit('ask_question', {
        'prompt': prompt,
        // 'userId': 'user123', // Replace with actual user ID
        // Optionally, include sessionId if needed
      });
      _controller.clear();
    }
  }

  @override
  void dispose() {
    socket.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Llama Chat'),
      ),
      body: Column(
        children: [
          ListView.builder(
            itemCount: messages.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(messages[index]),
              );
            },
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    onSubmitted: (value) => _sendMessage(),
                    decoration: InputDecoration(labelText: 'Ask a question'),
                  ),
                ),
                IconButton(
                  icon: Icon(Icons.send),
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

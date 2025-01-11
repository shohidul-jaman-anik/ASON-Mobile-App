import 'dart:convert';

class ChunkResponse {
  final String model;
  final DateTime createdAt;
  final String response;
  final bool done;

  ChunkResponse({
    required this.model,
    required this.createdAt,
    required this.response,
    required this.done,
  });

  // Factory constructor to create a ChunkResponse from JSON
  factory ChunkResponse.fromJson(Map<String, dynamic> json) {
    return ChunkResponse(
      model: json['model'],
      createdAt: DateTime.parse(json['created_at']),
      response: json['response'],
      done: json['done'],
    );
  }

  // Method to convert ChunkResponse to JSON
  Map<String, dynamic> toJson() {
    return {
      'model': model,
      'created_at': createdAt.toIso8601String(),
      'response': response,
      'done': done,
    };
  }
}

class ChunkWrapper {
  final ChunkResponse chunk;
  final bool done;

  ChunkWrapper({
    required this.chunk,
    required this.done,
  });

  // Factory constructor to create a ResponseWrapper from JSON
  factory ChunkWrapper.fromJson(Map<String, dynamic> json) {
    return ChunkWrapper(
      chunk: ChunkResponse.fromJson(jsonDecode(json['chunk'])),
      done: json['done'],
    );
  }

  // Method to convert ResponseWrapper to JSON
  Map<String, dynamic> toJson() {
    return {
      'chunk': chunk.toJson(),
      'done': done,
    };
  }
}

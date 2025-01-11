class GemmaHistoryModel {
  int statusCode;
  bool success;
  String message;
  UserData data;

  GemmaHistoryModel({
    required this.statusCode,
    required this.success,
    required this.message,
    required this.data,
  });

  factory GemmaHistoryModel.fromJson(Map<String, dynamic> json) {
    return GemmaHistoryModel(
      statusCode: json['statusCode'],
      success: json['success'],
      message: json['message'],
      data: UserData.fromJson(json['data']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'statusCode': statusCode,
      'success': success,
      'message': message,
      'data': data.toJson(),
    };
  }
}

class UserData {
  String id;
  String email;
  String profile;
  List<Gemma2AiSessions> gemma2AiSessions;

  UserData({
    required this.id,
    required this.email,
    required this.profile,
    required this.gemma2AiSessions,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    var sessionsFromJson = json['gemma2AiSessions'] as List;
    List<Gemma2AiSessions> sessionsList =
    sessionsFromJson.map((i) => Gemma2AiSessions.fromJson(i)).toList();

    return UserData(
      id: json['_id'],
      email: json['email'],
      profile: json['profile'],
      gemma2AiSessions: sessionsList,
    );
  }

  Map<String, dynamic> toJson() {
    List<Map<String, dynamic>> sessionsList =
    gemma2AiSessions.map((i) => i.toJson()).toList();

    return {
      '_id': id,
      'email': email,
      'profile': profile,
      'llamaAiSessions': sessionsList,
    };
  }
}

class Gemma2AiSessions {
  String id;
  String user;
  String sessionId;
  List<Response> responses;
  String createdAt;
  int v;

  Gemma2AiSessions({
    required this.id,
    required this.user,
    required this.sessionId,
    required this.responses,
    required this.createdAt,
    required this.v,
  });

  factory Gemma2AiSessions.fromJson(Map<String, dynamic> json) {
    var responsesFromJson = json['responses'] as List;
    List<Response> responsesList =
    responsesFromJson.map((i) => Response.fromJson(i)).toList();

    return Gemma2AiSessions(
      id: json['_id'],
      user: json['user'],
      sessionId: json['sessionId'],
      responses: responsesList,
      createdAt: json['createdAt'],
      v: json['__v'],
    );
  }

  Map<String, dynamic> toJson() {
    List<Map<String, dynamic>> responsesList =
    responses.map((i) => i.toJson()).toList();

    return {
      '_id': id,
      'user': user,
      'sessionId': sessionId,
      'responses': responsesList,
      'createdAt': createdAt,
      '__v': v,
    };
  }
}

class Response {
  String response;
  String prompt;
  bool done;
  int totalDuration;
  int loadDuration;
  String createdAt;
  String id;

  Response({
    required this.response,
    required this.prompt,
    required this.done,
    required this.totalDuration,
    required this.loadDuration,
    required this.createdAt,
    required this.id,
  });

  factory Response.fromJson(Map<String, dynamic> json) {
    return Response(
      response: json['response'],
      prompt: json['prompt'],
      done: json['done'],
      totalDuration: json['total_duration'],
      loadDuration: json['load_duration'],
      createdAt: json['created_at'],
      id: json['_id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'response': response,
      'prompt': prompt,
      'done': done,
      'total_duration': totalDuration,
      'load_duration': loadDuration,
      'created_at': createdAt,
      '_id': id,
    };
  }
}

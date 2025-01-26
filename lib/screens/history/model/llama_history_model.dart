class LlamaHistoryModel {
  final int? statusCode;
  final bool? success;
  final String? message;
  final Data? data;

  LlamaHistoryModel({
    this.statusCode,
    this.success,
    this.message,
    this.data,
  });

  LlamaHistoryModel copyWith({
    int? statusCode,
    bool? success,
    String? message,
    Data? data,
  }) {
    return LlamaHistoryModel(
      statusCode: statusCode ?? this.statusCode,
      success: success ?? this.success,
      message: message ?? this.message,
      data: data ?? this.data,
    );
  }

  LlamaHistoryModel.fromJson(Map<String, dynamic> json)
      : statusCode = json['statusCode'] as int?,
        success = json['success'] as bool?,
        message = json['message'] as String?,
        data = (json['data'] as Map<String, dynamic>?) != null ? Data.fromJson(json['data'] as Map<String, dynamic>) : null;

  Map<String, dynamic> toJson() => {'statusCode': statusCode, 'success': success, 'message': message, 'data': data?.toJson()};
}

class Data {
  final String? id;
  final String? email;
  final List<LlamaAiSessions>? llamaAiSessions;

  Data({
    this.id,
    this.email,
    this.llamaAiSessions,
  });

  Data copyWith({
    String? id,
    String? email,
    List<LlamaAiSessions>? llamaAiSessions,
  }) {
    return Data(
      id: id ?? this.id,
      email: email ?? this.email,
      llamaAiSessions: llamaAiSessions ?? this.llamaAiSessions,
    );
  }

  Data.fromJson(Map<String, dynamic> json)
      : id = json['_id'] as String?,
        email = json['email'] as String?,
        llamaAiSessions = (json['llamaAiSessions'] as List?)?.map((dynamic e) => LlamaAiSessions.fromJson(e as Map<String, dynamic>)).toList();

  Map<String, dynamic> toJson() => {'_id': id, 'email': email, 'llamaAiSessions': llamaAiSessions?.map((e) => e.toJson()).toList()};
}

class LlamaAiSessions {
  final String? id;
  final String? user;
  final String? sessionId;
  final List<Responses>? responses;
  final String? createdAt;
  final int? v;

  LlamaAiSessions({
    this.id,
    this.user,
    this.sessionId,
    this.responses,
    this.createdAt,
    this.v,
  });

  LlamaAiSessions copyWith({
    String? id,
    String? user,
    String? sessionId,
    List<Responses>? responses,
    String? createdAt,
    int? v,
  }) {
    return LlamaAiSessions(
      id: id ?? this.id,
      user: user ?? this.user,
      sessionId: sessionId ?? this.sessionId,
      responses: responses ?? this.responses,
      createdAt: createdAt ?? this.createdAt,
      v: v ?? this.v,
    );
  }

  LlamaAiSessions.fromJson(Map<String, dynamic> json)
      : id = json['_id'] as String?,
        user = json['user'] as String?,
        sessionId = json['sessionId'] as String?,
        responses = (json['responses'] as List?)?.map((dynamic e) => Responses.fromJson(e as Map<String, dynamic>)).toList(),
        createdAt = json['createdAt'] as String?,
        v = json['__v'] as int?;

  Map<String, dynamic> toJson() =>
      {'_id': id, 'user': user, 'sessionId': sessionId, 'responses': responses?.map((e) => e.toJson()).toList(), 'createdAt': createdAt, '__v': v};
}

class Responses {
  final String? prompt;
  final String? model;
  final String? reply;
  final String? totalTime;
  final String? id;

  Responses({
    this.prompt,
    this.model,
    this.reply,
    this.totalTime,
    this.id,
  });

  Responses copyWith({
    String? prompt,
    String? model,
    String? reply,
    String? totalTime,
    String? id,
  }) {
    return Responses(
      prompt: prompt ?? this.prompt,
      model: model ?? this.model,
      reply: reply ?? this.reply,
      totalTime: totalTime ?? this.totalTime,
      id: id ?? this.id,
    );
  }

  Responses.fromJson(Map<String, dynamic> json)
      : prompt = json['prompt'] as String?,
        model = json['model'] as String?,
        reply = json['reply'] as String?,
        totalTime = json['total_time'] as String?,
        id = json['_id'] as String?;

  Map<String, dynamic> toJson() => {'prompt': prompt, 'model': model, 'reply': reply, 'total_time': totalTime, '_id': id};
}

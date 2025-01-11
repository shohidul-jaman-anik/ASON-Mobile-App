class ChatResponse {
  final int? statusCode;
  final bool? success;
  final String? message;
  final ResponseData? data;

  ChatResponse({
    this.statusCode,
    this.success,
    this.message,
    this.data,
  });

  factory ChatResponse.fromJson(Map<String, dynamic> json) {
    return ChatResponse(
      statusCode: json['statusCode'] as int?,
      success: json['success'] as bool?,
      message: json['message'] as String?,
      data: json['data'] != null
          ? ResponseData.fromJson(json['data'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'statusCode': statusCode,
      'success': success,
      'message': message,
      'data': data?.toJson(),
    };
  }
}

class ResponseData {
  final int? statusCode;
  final bool? success;
  final String? message;
  final String? sessionId;
  final ResponseDataDetails? responseData;

  ResponseData({
    this.statusCode,
    this.success,
    this.message,
    this.sessionId,
    this.responseData,
  });

  factory ResponseData.fromJson(Map<String, dynamic> json) {
    return ResponseData(
      statusCode: json['statusCode'] as int?,
      success: json['success'] as bool?,
      message: json['message'] as String?,
      sessionId: json['sessionId'] as String?,
      responseData: json['responseData'] != null
          ? ResponseDataDetails.fromJson(
              json['responseData'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'statusCode': statusCode,
      'success': success,
      'message': message,
      'sessionId': sessionId,
      'responseData': responseData?.toJson(),
    };
  }
}

class ResponseDataDetails {
  final String? response;
  final String? prompt;
  final bool? done;
  final int? totalDuration;
  final int? loadDuration;
  final DateTime? createdAt;

  ResponseDataDetails({
    this.response,
    this.prompt,
    this.done,
    this.totalDuration,
    this.loadDuration,
    this.createdAt,
  });

  factory ResponseDataDetails.fromJson(Map<String, dynamic> json) {
    return ResponseDataDetails(
      response: json['response'] as String?,
      prompt: json['prompt'] as String?,
      done: json['done'] as bool?,
      totalDuration: json['total_duration'] as int?,
      loadDuration: json['load_duration'] as int?,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'response': response,
      'prompt': prompt,
      'done': done,
      'total_duration': totalDuration,
      'load_duration': loadDuration,
      'created_at': createdAt?.toIso8601String(),
    };
  }
}

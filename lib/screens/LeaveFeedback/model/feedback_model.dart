class FeedbackModel {
  final int? statusCode;
  final bool? success;
  final String? message;
  final String? error;

  FeedbackModel({
    required this.statusCode,
    required this.success,
    required this.message,
    required this.error,
  });

  factory FeedbackModel.fromJson(Map<String, dynamic> json) {
    return FeedbackModel(
      statusCode: json['statusCode'],
      success: json['success'],
      message: json['message'],
      error: json['error'],
    );
  }
}

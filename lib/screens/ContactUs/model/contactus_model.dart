class ContactusModel {
  final int? statusCode;
  final bool? success;
  final String? message;
  final String? error;

  ContactusModel({
    required this.statusCode,
    required this.success,
    required this.message,
    required this.error,
  });

  factory ContactusModel.fromJson(Map<String, dynamic> json) {
    return ContactusModel(
      statusCode: json['statusCode'],
      success: json['success'],
      message: json['message'],
      error: json['error'],
    );
  }
}

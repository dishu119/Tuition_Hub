class Request {
  final int? id; // id can be null for new requests before insertion
  final int tutorId; // Change to int based on your DB schema for tutorId
  final String parentName;
  final String message;

  Request({
    this.id,
    required this.tutorId,
    required this.parentName,
    required this.message,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'tutorId': tutorId, // Match column name from DB
      'parentName': parentName,
      'message': message,
    };
  }

  factory Request.fromMap(Map<String, dynamic> map) {
    return Request(
      id: map['id'] as int,
      tutorId: map['tutorId'] as int, // Match column name from DB
      parentName: map['parentName'] as String,
      message: map['message'] as String,
    );
  }
}
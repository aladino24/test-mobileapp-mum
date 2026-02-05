class CutiModel {
  String? id;
  String userId;
  String reason;
  String status;
  DateTime startDate;
  DateTime endDate;
  DateTime? createdAt;

  CutiModel({
    this.id,
    required this.userId,
    required this.reason,
    this.status = 'Menunggu',
    required this.startDate,
    required this.endDate,
    this.createdAt,
  });

  factory CutiModel.fromJson(Map<String, dynamic> json) => CutiModel(
        id: json['id'],
        userId: json['userid'],
        reason: json['reason'],
        status: json['status'],
        startDate: DateTime.parse(json['tanggalmulai']),
        endDate: DateTime.parse(json['tanggalselesai']),
        createdAt: json['createdAt'] != null ? DateTime.parse(json['createdAt']) : null,
      );

  Map<String, dynamic> toJson() => {
        'userid': userId,
        'reason': reason,
        'status': status,
        'tanggalmulai': startDate.toIso8601String(),
        'tanggalselesai': endDate.toIso8601String(),
      };
}

class ApplicationModel {
  final String id;
  final String userId;
  final String offerId;
  final String status; // 'En cours', 'Accepté', 'Refusé', 'Terminé'
  final DateTime appliedAt;
  final String jobTitle;      // Cache for history view
  final String companyName;  // Cache for history view

  ApplicationModel({
    required this.id,
    required this.userId,
    required this.offerId,
    required this.status,
    required this.appliedAt,
    required this.jobTitle,
    required this.companyName,
  });

  factory ApplicationModel.fromJson(Map<String, dynamic> json) {
    return ApplicationModel(
      id: json['id'],
      userId: json['userId'],
      offerId: json['offerId'],
      status: json['status'],
      appliedAt: json['appliedAt'] != null 
          ? DateTime.parse(json['appliedAt']) 
          : DateTime.now(),
      jobTitle: json['jobTitle'] ?? 'Poste inconnu',
      companyName: json['companyName'] ?? 'Entreprise inconnue',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'offerId': offerId,
      'status': status,
      'appliedAt': appliedAt.toIso8601String(),
      'jobTitle': jobTitle,
      'companyName': companyName,
    };
  }
}

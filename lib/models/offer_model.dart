class OfferModel {
  final String id;
  final String title;
  final String company;
  final String location;
  final String description;
  final int matchPercentage;
  final String contractType; // CDI, CDD, Stage...
  final String salary;
  final String? logoUrl;
  final List<String> skillsRequired;
  final DateTime createdAt;
  final DateTime? deadline;

  OfferModel({
    required this.id,
    required this.title,
    required this.company,
    required this.location,
    required this.description,
    this.matchPercentage = 0,
    this.contractType = 'CDI',
    this.salary = 'À discuter',
    this.logoUrl,
    this.skillsRequired = const [],
    required this.createdAt,
    this.deadline,
  });

  factory OfferModel.fromJson(Map<String, dynamic> json) {
    return OfferModel(
      id: json['id'],
      title: json['title'],
      company: json['company'],
      location: json['location'],
      description: json['description'],
      matchPercentage: json['matchPercentage'] ?? 0,
      contractType: json['contractType'] ?? 'CDI',
      salary: json['salary'] ?? 'À discuter',
      logoUrl: json['logoUrl'],
      skillsRequired: List<String>.from(json['skillsRequired'] ?? []),
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt']) 
          : DateTime.now(),
      deadline: json['deadline'] != null 
          ? DateTime.parse(json['deadline']) 
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'company': company,
      'location': location,
      'description': description,
      'matchPercentage': matchPercentage,
      'contractType': contractType,
      'salary': salary,
      'logoUrl': logoUrl,
      'skillsRequired': skillsRequired,
      'createdAt': createdAt.toIso8601String(),
      'deadline': deadline?.toIso8601String(),
    };
  }
}

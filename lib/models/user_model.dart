class UserModel {
  final String id;
  final String name;
  final String email;
  final String cvUrl;
  final String? photoUrl;
  final String? birthDate;
  final String? address;
  final String? linkedinUrl;
  final List<String> skills;
  final List<Map<String, String>> experiences; // [{ 'title': '...', 'description': '...' }]
  final List<Map<String, String>> education;   // [{ 'title': '...', 'company': '...', 'date': '...', 'description': '...' }]
  final List<String> preferences;
  final String? profession;
  final String? portfolioUrl;
  final String? portfolioDescription;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.cvUrl,
    this.photoUrl,
    this.birthDate,
    this.address,
    this.linkedinUrl,
    this.skills = const [],
    this.experiences = const [],
    this.education = const [],
    this.preferences = const [],
    this.profession,
    this.portfolioUrl,
    this.portfolioDescription,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      cvUrl: json['cvUrl'] ?? '',
      photoUrl: json['photoUrl'],
      birthDate: json['birthDate'],
      address: json['address'],
      linkedinUrl: json['linkedinUrl'],
      skills: List<String>.from(json['skills'] ?? []),
      experiences: List<Map<String, String>>.from(
        (json['experiences'] ?? []).map((e) => Map<String, String>.from(e)),
      ),
      education: List<Map<String, String>>.from(
        (json['education'] ?? []).map((e) => Map<String, String>.from(e)),
      ),
      preferences: List<String>.from(json['preferences'] ?? []),
      profession: json['profession'],
      portfolioUrl: json['portfolioUrl'],
      portfolioDescription: json['portfolioDescription'],
    );
  }

  UserModel copyWith({
    String? name,
    String? email,
    String? cvUrl,
    String? photoUrl,
    String? birthDate,
    String? address,
    String? linkedinUrl,
    List<String>? skills,
    List<Map<String, String>>? experiences,
    List<Map<String, String>>? education,
    List<String>? preferences,
    String? profession,
    String? portfolioUrl,
    String? portfolioDescription,
  }) {
    return UserModel(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      cvUrl: cvUrl ?? this.cvUrl,
      photoUrl: photoUrl ?? this.photoUrl,
      birthDate: birthDate ?? this.birthDate,
      address: address ?? this.address,
      linkedinUrl: linkedinUrl ?? this.linkedinUrl,
      skills: skills ?? this.skills,
      experiences: experiences ?? this.experiences,
      education: education ?? this.education,
      preferences: preferences ?? this.preferences,
      profession: profession ?? this.profession,
      portfolioUrl: portfolioUrl ?? this.portfolioUrl,
      portfolioDescription: portfolioDescription ?? this.portfolioDescription,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'cvUrl': cvUrl,
      'photoUrl': photoUrl,
      'birthDate': birthDate,
      'address': address,
      'linkedinUrl': linkedinUrl,
      'skills': skills,
      'experiences': experiences,
      'education': education,
      'preferences': preferences,
      'profession': profession,
      'portfolioUrl': portfolioUrl,
      'portfolioDescription': portfolioDescription,
    };
  }
}

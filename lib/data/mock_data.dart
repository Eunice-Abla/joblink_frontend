import '../models/user_model.dart';
import '../models/offer_model.dart';
import '../models/application_model.dart';

//class MockData son rôle est de simuler les données de l'utilisateur
class MockData {
  static final UserModel mockUser = UserModel(
    id: "user-123",
    name: "Koffi Mensah",
    email: "koffi.mensah@email.tg",
    cvUrl: "https://example.com/cv.pdf",
    address: "Lomé, Togo",
    skills: ["Flutter", "Dart", "Spring Boot", "Git"],
    experiences: [
      {
        "title": "Développeur Mobile",
        "company": "TechAfrica",
        "date": "2022 - Présent",
        "description": "Développement d'applications Flutter pour le secteur bancaire."
      }
    ],
    preferences: ["Télétravail", "CDI", "Haut salaire"],
  );

  static final List<OfferModel> mockOffers = [
    OfferModel(
      id: "offer-1",
      title: "Développeur Full Stack Senior",
      company: "TechAfrique Solutions",
      location: "Lomé, Togo",
      description: "Nous recherchons un développeur passionné par Spring Boot et Flutter.",
      matchPercentage: 95,
      contractType: "CDI",
      salary: "800.000 - 1.200.000 FCFA",
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      skillsRequired: ["Java", "Flutter", "Spring Boot"],
    ),
    OfferModel(
      id: "offer-2",
      title: "Designer UI/UX",
      company: "Digital Afrique",
      location: "Abidjan, Côte d'Ivoire",
      description: "Rejoignez notre équipe créative pour concevoir des expériences uniques.",
      matchPercentage: 75,
      contractType: "Stage",
      salary: "200.000 FCFA",
      createdAt: DateTime.now().subtract(const Duration(hours: 5)),
      skillsRequired: ["Figma", "Adobe XD"],
    ),
    OfferModel(
      id: "offer-3",
      title: "Data Analyst",
      company: "AfriData Analytics",
      location: "Dakar, Sénégal",
      description: "Analyse de données massives pour le secteur de l'agro-industrie.",
      matchPercentage: 60,
      contractType: "CDD",
      salary: "500.000 FCFA",
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
      skillsRequired: ["Python", "SQL", "Tableau"],
    ),
  ];

  static final List<ApplicationModel> mockApplications = [
    ApplicationModel(
      id: "app-1",
      userId: "user-123",
      offerId: "offer-1",
      status: "En cours",
      appliedAt: DateTime.now().subtract(const Duration(days: 2)),
      jobTitle: "Développeur Full Stack Senior",
      companyName: "TechAfrique Solutions",
    ),
  ];
}

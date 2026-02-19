import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/offer_model.dart';
import '../providers/application_provider.dart';
import '../providers/user_provider.dart';
import 'package:intl/intl.dart';
import 'cv_form_page.dart';

class OfferDetailPage extends StatelessWidget {
  final OfferModel offer;

  const OfferDetailPage({super.key, required this.offer});

  void _apply(BuildContext context) async {
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    final appProvider = Provider.of<ApplicationProvider>(context, listen: false);

    if (userProvider.user == null) return;

    // Vérifier si l'utilisateur a un CV
    if (userProvider.user!.cvUrl.isEmpty) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          title: const Text("CV Manquant"),
          content: const Text("Veuillez d'abord compléter votre profil ou uploader un CV pour postuler."),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Plus tard"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const CvFormPage()),
                );
              },
              child: const Text("Mon CV"),
            ),
          ],
        ),
      );
      return;
    }

    final error = await appProvider.submitApplication(
      userId: userProvider.user!.id,
      offer: offer,
    );

    if (context.mounted) {
      if (error != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error), backgroundColor: Colors.red),
        );
      } else {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text("Candidature envoyée !"),
            content: Text("Votre candidature pour le poste de ${offer.title} chez ${offer.company} a été transmise avec succès."),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context); // Fermer le dialogue
                  Navigator.pop(context); // Retourner à l'accueil
                },
                child: const Text("OK"),
              ),
            ],
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Détail de l'offre"),
        backgroundColor: const Color.fromARGB(255, 0, 19, 233),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Image & Basic Info
            Container(
              padding: const EdgeInsets.all(24),
              color: const Color.fromARGB(255, 0, 19, 233).withOpacity(0.05),
              child: Row(
                children: [
                  Container(
                    width: 70,
                    height: 70,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 10,
                        )
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: offer.logoUrl != null
                          ? Image.network(offer.logoUrl!, fit: BoxFit.cover)
                          : const Icon(Icons.business, size: 40, color: Colors.grey),
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          offer.title,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          offer.company,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[700],
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Info Cards
                  Row(
                    children: [
                      _buildDetailBadge(Icons.location_on, offer.location),
                      const SizedBox(width: 12),
                      _buildDetailBadge(Icons.access_time, offer.contractType),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _buildDetailBadge(Icons.monetization_on, offer.salary),

                  const SizedBox(height: 32),

                  // Description
                  const Text(
                    "Description du poste",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    offer.description,
                    style: TextStyle(fontSize: 15, color: Colors.grey[800], height: 1.5),
                  ),

                  const SizedBox(height: 32),

                  // Skills Required
                  if (offer.skillsRequired.isNotEmpty) ...[
                    const Text(
                      "Compétences requises",
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: offer.skillsRequired.map((skill) => Chip(
                        label: Text(skill),
                        backgroundColor: const Color.fromARGB(255, 0, 19, 233).withOpacity(0.1),
                        side: BorderSide.none,
                      )).toList(),
                    ),
                  ],

                  const SizedBox(height: 32),

                  // Extra Info
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Publiée le",
                            style: TextStyle(color: Colors.grey, fontSize: 13),
                          ),
                          Text(
                            DateFormat('dd MMM yyyy').format(offer.createdAt),
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      if (offer.deadline != null)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            const Text(
                              "Date limite",
                              style: TextStyle(color: Colors.red, fontSize: 13),
                            ),
                            Text(
                              DateFormat('dd MMM yyyy').format(offer.deadline!),
                              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
                            ),
                          ],
                        ),
                    ],
                  ),

                  const SizedBox(height: 48),

                  // Apply Button
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () => _apply(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 0, 19, 233),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Text(
                        "Postuler avec mon CV",
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailBadge(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: Colors.grey[600]),
          const SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(color: Colors.grey[800], fontSize: 14),
          ),
        ],
      ),
    );
  }
}

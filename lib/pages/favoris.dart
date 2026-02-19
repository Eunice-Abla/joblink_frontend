import 'package:flutter/material.dart';

class Favoris extends StatefulWidget {
  const Favoris({super.key});

  @override
  State<Favoris> createState() => _FavorisState();
}

class _FavorisState extends State<Favoris> {
  // Liste des offres favorites (vide au départ)
  final List<Map<String, dynamic>> _offresFavorites = [
    // Exemples d'offres favorites (vous pouvez les retirer pour commencer avec une liste vide)
    {
      "title": "Développeur Full Stack",
      "company": "TechAfrique Solutions",
      "match": 90,
      "location": "Lomé, Togo",
      "contract": "CDI",
      "salary": "2.5M - 4M FCFA",
      "timeAgo": "Il y a 2 jours",
      "imageUrl": "https://ui-avatars.com/api/?name=TS&background=007bff&color=fff&size=150",
    },
    {
      "title": "Designer UX/UI",
      "company": "Digital Afrique",
      "match": 88,
      "location": "Abidjan, Côte d'Ivoire",
      "contract": "CDI",
      "salary": "2M - 3M FCFA",
      "timeAgo": "Il y a 3 jours",
      "imageUrl": "https://ui-avatars.com/api/?name=DA&background=28a745&color=fff&size=150",
    },
  ];

  void _retirerFavori(int index) {
    setState(() {
      _offresFavorites.removeAt(index);
    });
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Offre retirée des favoris"),
        duration: Duration(seconds: 2),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.favorite, color: Colors.white, size: 28),
                SizedBox(width: 10),
                Text(
                  "Mes Favoris",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              "${_offresFavorites.length} offre${_offresFavorites.length > 1 ? 's' : ''} sauvegardée${_offresFavorites.length > 1 ? 's' : ''}",
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),
          ],
        ),
        toolbarHeight: 110,
        backgroundColor: const Color.fromARGB(255, 0, 19, 233),
      ),
      body: _offresFavorites.isEmpty
          ? _buildEmptyState()
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: _offresFavorites.length,
              separatorBuilder: (context, index) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final offre = _offresFavorites[index];
                return _buildJobCard(
                  title: offre["title"],
                  company: offre["company"],
                  match: offre["match"],
                  location: offre["location"],
                  contract: offre["contract"],
                  salary: offre["salary"],
                  timeAgo: offre["timeAgo"],
                  imageUrl: offre["imageUrl"],
                  onRemove: () => _retirerFavori(index),
                );
              },
            ),
    );
  }

  // État vide quand il n'y a pas de favoris
  Widget _buildEmptyState() {
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 40),
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 240, 242, 255),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.favorite_border,
                size: 80,
                color: Color.fromARGB(255, 0, 19, 233),
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              "Aucun favori pour le moment",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color.fromRGBO(33, 33, 33, 1),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            const Text(
              "Sauvegardez vos offres préférées en cliquant sur le cœur",
              style: TextStyle(
                fontSize: 15,
                color: Color.fromRGBO(117, 117, 117, 1),
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // Carte d'offre d'emploi
  Widget _buildJobCard({
    required String title,
    required String company,
    required int match,
    required String location,
    required String contract,
    required String salary,
    required String timeAgo,
    String? imageUrl,
    required VoidCallback onRemove,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: const Color.fromRGBO(158, 158, 158, 0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Première ligne : Image + Titre + Badge + Bouton Supprimer
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Image à gauche
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: const Color.fromRGBO(250, 250, 250, 1),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: imageUrl != null
                        ? Image.network(imageUrl, fit: BoxFit.cover)
                        : const Icon(
                            Icons.business,
                            color: Color.fromRGBO(189, 189, 189, 1),
                            size: 24,
                          ),
                  ),
                ),
                const SizedBox(width: 12),

                // Titre et entreprise
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color.fromRGBO(33, 33, 33, 1),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        company,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color.fromRGBO(117, 117, 117, 1),
                        ),
                      ),
                    ],
                  ),
                ),

                // Badge match
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: match > 85
                        ? const Color.fromRGBO(232, 245, 233, 1)
                        : match > 70
                            ? const Color.fromRGBO(255, 243, 224, 1)
                            : const Color.fromRGBO(255, 235, 238, 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    "$match% match",
                    style: TextStyle(
                      color: match > 85
                          ? const Color.fromRGBO(46, 125, 50, 1)
                          : match > 70
                              ? const Color.fromRGBO(245, 124, 0, 1)
                              : const Color.fromRGBO(211, 47, 47, 1),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                // Bouton supprimer
                IconButton(
                  onPressed: onRemove,
                  icon: const Icon(
                    Icons.favorite,
                    color: Colors.red,
                    size: 24,
                  ),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Deuxième ligne : Localisation et type de contrat
            Row(
              children: [
                _buildInfoItem(Icons.location_on, location),
                const SizedBox(width: 16),
                _buildInfoItem(Icons.business_center, contract),
              ],
            ),

            const SizedBox(height: 8),

            // Troisième ligne : Salaire
            _buildInfoItem(Icons.attach_money, salary),

            const SizedBox(height: 16),

            // Quatrième ligne : Date
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  timeAgo,
                  style: const TextStyle(
                    color: Color.fromRGBO(158, 158, 158, 1),
                    fontSize: 13,
                  ),
                ),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 0, 19, 233),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    "Voir l'offre",
                    style: TextStyle(fontSize: 13, color: Colors.white),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Fonction utilitaire pour créer un élément d'info avec icône
  Widget _buildInfoItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: const Color.fromRGBO(158, 158, 158, 1)),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(
            color: Color.fromRGBO(97, 97, 97, 1),
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
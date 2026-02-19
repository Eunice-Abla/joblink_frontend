import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/offer_provider.dart';
import '../models/offer_model.dart';
import 'offer_detail_page.dart';

class Accueil extends StatefulWidget {
  @override
  State<Accueil> createState() => _AccueilState();
}

class _AccueilState extends State<Accueil> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = "";

  @override
  Widget build(BuildContext context) {
    final offerProvider = Provider.of<OfferProvider>(context);
    final offers = offerProvider.searchOffers(_searchQuery);

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Joblink",
          style: TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications, color: Colors.white),
          ),
        ],
        backgroundColor: const Color.fromARGB(255, 0, 19, 233),
      ),
      body: Column(
        children: [
          // Section bleue avec barre de recherche
          Container(
            color: const Color.fromARGB(255, 0, 19, 233),
            padding: const EdgeInsets.all(20),
            width: double.infinity,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Trouvez votre emploi idéal",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) {
                      setState(() {
                        _searchQuery = value;
                      });
                    },
                    decoration: const InputDecoration(
                      hintText: "Poste, localisation, entreprise...",
                      border: InputBorder.none,
                      icon: Icon(Icons.search, color: Colors.grey),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Filtres
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            color: Colors.white,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildFilterChip("Tout", true),
                  const SizedBox(width: 8),
                  _buildFilterChip("CDI", false),
                  const SizedBox(width: 8),
                  _buildFilterChip("CDD", false),
                  const SizedBox(width: 8),
                  _buildFilterChip("Stage", false),
                  const SizedBox(width: 8),
                  _buildFilterChip("Plus de filtres", false, isMore: true),
                ],
              ),
            ),
          ),

          // Liste des offres
          Expanded(
            child: offerProvider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : offers.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
                            const SizedBox(height: 16),
                            Text(
                              "Aucune offre trouvée",
                              style: TextStyle(color: Colors.grey[600], fontSize: 16),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: offers.length,
                        itemBuilder: (context, index) {
                          final offer = offers[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16),
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => OfferDetailPage(offer: offer),
                                  ),
                                );
                              },
                              child: _buildJobCard(offer),
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
  // Fonction pour créer un filtre
  Widget _buildFilterChip(String text, bool isSelected, {bool isMore = false}) {
    if (isMore) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          border: Border.all(color: const Color.fromRGBO(224, 224, 224, 1)),
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
        ),
        child: Row(
          children: [
            Text(text, style: const TextStyle(fontSize: 14)),
            const SizedBox(width: 4),
            const Icon(Icons.filter_list, size: 16),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected
            ? const Color.fromARGB(255, 0, 19, 233)
            : const Color.fromRGBO(245, 245, 245, 1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: isSelected ? Colors.white : const Color.fromRGBO(66, 66, 66, 1),
          fontSize: 14,
          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
        ),
      ),
    );
  }

  // Fonction pour créer une carte d'emploi dynamique
  Widget _buildJobCard(OfferModel offer) {
    // Calcul simpliste du temps écoulé
    final difference = DateTime.now().difference(offer.createdAt);
    String timeAgo;
    if (difference.inDays > 0) {
      timeAgo = "Il y a ${difference.inDays} jours";
    } else if (difference.inHours > 0) {
      timeAgo = "Il y a ${difference.inHours} heures";
    } else {
      timeAgo = "À l'instant";
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(
            color: Color.fromRGBO(158, 158, 158, 0.1),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: const Color.fromRGBO(250, 250, 250, 1),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: offer.logoUrl != null && offer.logoUrl!.isNotEmpty
                        ? Image.network(offer.logoUrl!, fit: BoxFit.cover)
                        : const Icon(
                            Icons.business,
                            color: Color.fromRGBO(189, 189, 189, 1),
                            size: 24,
                          ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        offer.title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color.fromRGBO(33, 33, 33, 1),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        offer.company,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color.fromRGBO(117, 117, 117, 1),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: offer.matchPercentage > 85
                        ? const Color.fromRGBO(232, 245, 233, 1)
                        : offer.matchPercentage > 70
                            ? const Color.fromRGBO(255, 243, 224, 1)
                            : const Color.fromRGBO(255, 235, 238, 1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    "${offer.matchPercentage}% match",
                    style: TextStyle(
                      color: offer.matchPercentage > 85
                          ? const Color.fromRGBO(46, 125, 50, 1)
                          : offer.matchPercentage > 70
                              ? const Color.fromRGBO(245, 124, 0, 1)
                              : const Color.fromRGBO(211, 47, 47, 1),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _buildInfoItem(Icons.location_on, offer.location),
                const SizedBox(width: 16),
                _buildInfoItem(Icons.business_center, offer.contractType),
              ],
            ),
            const SizedBox(height: 8),
            _buildInfoItem(Icons.attach_money, offer.salary),
            const SizedBox(height: 16),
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
                if (difference.inDays < 2)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color.fromRGBO(227, 242, 253, 1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.new_releases,
                          size: 12,
                          color: Color.fromRGBO(21, 101, 192, 1),
                        ),
                        SizedBox(width: 4),
                        Text(
                          "Nouveau",
                          style: TextStyle(
                            color: Color.fromRGBO(21, 101, 192, 1),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 16, color: const Color.fromRGBO(158, 158, 158, 1)),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(color: Color.fromRGBO(97, 97, 97, 1), fontSize: 14),
        ),
      ],
    );
  }
}

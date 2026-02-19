import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../models/user_model.dart';
import 'cv_form_page.dart';

class Profil extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final userProvider = Provider.of<UserProvider>(context);
    final user = userProvider.user;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ... (Stack with images remains same)
            // I'll need to keep the stack code but I'll update it later if needed.
            // For now let's just update the name and email fields.
          // ---------------- SECTION HÉRO (padding uniquement sous l'image) ------------

// --- PARTIE 1 : IMAGE (AUCUN PADDING) ---
Container(
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: const BorderRadius.only(
      bottomLeft: Radius.circular(30),
      bottomRight: Radius.circular(30),
    ),
    boxShadow: [
      BoxShadow(
        color: Colors.black12,
        blurRadius: 8,
        offset: Offset(0, 4),
      )
    ],
  ),
  child: Stack(
    alignment: Alignment.center,
    children: [
      Container(
        height: 220,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image:  NetworkImage(
                "https://c1.wallpaperflare.com/preview/595/1003/783/code-coder-coding-computer.jpg?w=1200",
              ),            fit: BoxFit.cover,
          ),
        ),
      ),

      Positioned(
        top: 40,
        right: 16,
        child: CircleAvatar(
          backgroundColor: Colors.white,
          child: IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {},
          ),
        ),
      ),

      Positioned(
        bottom: -40,
        child: CircleAvatar(
          radius: 55,
          backgroundColor: Colors.white,
          child: const CircleAvatar(
            radius: 50,
            // backgroundImage: AssetImage("../../assets/images/avatar.jpg"),
            backgroundImage: NetworkImage(
              "https://media.istockphoto.com/id/1372065700/photo/portrait-of-a-confident-young-businessman-working-in-a-modern-office.jpg?s=612x612&w=0&k=20&c=oPRp9aiGEb_00Y0Q_eR40MiOisM2eFfeP7lDf0IqJDw=",
            ),          ),
        ),
      ),
    ],
  ),
),
// --- PARTIE 2 : CONTENU AVEC BORDER RADIUS ET PADDING EXTERNE ---

Padding(
  padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 16),
  child: Container(
    decoration: const BoxDecoration(
      color: Colors.white,

      // ❗ UNIQUEMENT EN BAS
      borderRadius: BorderRadius.only(
        bottomLeft: Radius.circular(20),
        bottomRight: Radius.circular(20),
      ),

      boxShadow: [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 6,
          offset: Offset(0, 3),
        ),
      ],
    ),

    child: Column(
      children: [
        const SizedBox(height: 50),
        Text(
          user?.name ?? "Utilisateur",
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),

        Text(
          user?.profession ?? "Candidat", // Dynamic profession
          style: const TextStyle(fontSize: 17, color: Colors.grey),
        ),
        const SizedBox(height: 6),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.location_on, color: Colors.grey, size: 18),
            const SizedBox(width: 4),
            Text(user?.address ?? "Non précisé", style: const TextStyle(color: Colors.grey)),
          ],
        ),

        const SizedBox(height: 20),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton.icon(
              onPressed: () => _editBasicInfo(context, userProvider),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 235, 153, 250),
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.edit),
              label: const Text("Modifier le profil"),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                elevation: 1,
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Icon(Icons.share),
            ),
          ],
        ),

        const SizedBox(height: 30),
        const Divider(),

        Column(
          children: [
            ListTile(
              leading: const Icon(Icons.email_outlined),
              title: Text(user?.email ?? "email@exemple.com"),
            ),
            if (user?.address != null && user!.address!.isNotEmpty)
              ListTile(
                leading: const Icon(Icons.location_on_outlined),
                title: Text(user!.address!),
              ),
            if (user?.linkedinUrl != null && user!.linkedinUrl!.isNotEmpty)
              ListTile(
                leading: const Icon(Icons.link),
                title: Text(user!.linkedinUrl!),
              ),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.red),
              title: const Text("Déconnexion", style: TextStyle(color: Colors.red)),
              onTap: () {
                Provider.of<UserProvider>(context, listen: false).signOut();
              },
            ),
          ],
        ),
      ],
    ),
  ),
),

        
        
           // ---------------------- PADDING GLOBAL ----------------------
            Padding(
              padding: const EdgeInsets.all(18), // AJOUT
              child: Column(
                children: [
                  const SizedBox(height: 30),

                  // ---------------------- SECTION MON CV ----------------------
                  _sectionContainer(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: const [
                                Icon(Icons.description_outlined, color: Color(0xFF9C27FF), size: 30),
                                SizedBox(width: 10),
                                Text("Mon CV", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                              ],
                            ),
                            if (user?.cvUrl != null && user!.cvUrl.isNotEmpty)
                              ElevatedButton.icon(
                                onPressed: () {},
                                icon: const Icon(Icons.download),
                                label: const Text("Télécharger"),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: Colors.black87,
                                  elevation: 1,
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    side: BorderSide(color: Colors.grey.shade300),
                                  ),
                                ),
                              )
                          ],
                        ),
                        const SizedBox(height: 20),
                        Text(
                          (user?.cvUrl != null && user!.cvUrl.isNotEmpty)
                              ? "CV_${user!.name.replaceAll(' ', '_')}.pdf"
                              : "Aucun CV téléchargé",
                          style: const TextStyle(color: Colors.black54),
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (context) => const CvFormPage()),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromARGB(255, 235, 153, 250),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text("Mettre à jour mon CV", style: TextStyle(fontSize: 16)),
                          ),
                        )
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // ---------------------- SECTION COMPÉTENCES ----------------------
                  _sectionContainer(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: const [
                            Icon(Icons.emoji_events_outlined, color: Color(0xFF9C27FF), size: 28),
                            SizedBox(width: 10),
                            Text("Compétences",
                                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: user?.skills.map((skill) => _skillChip(skill, userProvider)).toList() ?? [
                            const Text("Aucune compétence ajoutée", style: TextStyle(color: Colors.grey))
                          ],
                        ),
                        const SizedBox(height: 25),
                        InkWell(
                          onTap: () => _showAddSkillDialog(context, userProvider),
                          child: Row(
                            children: const [
                              Icon(Icons.add_circle_outline, color: Color(0xFF9C27FF), size: 22),
                              SizedBox(width: 8),
                              Text(
                                "Ajouter une compétence",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Color(0xFF9C27FF),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // ---------------------- SECTION EXPERIENCE ----------------------
                  _sectionContainer(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          const Icon(Icons.work_outline, color: Colors.purple),
                          const SizedBox(width: 10),
                          const Text("Expérience professionnelle",
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          const Spacer(),
                          IconButton(
                            icon: const Icon(Icons.add, color: Colors.purple),
                            onPressed: () => _showAddExperienceDialog(context, userProvider),
                          ),
                        ]),
                        const SizedBox(height: 20),
                        if (user?.experiences == null || user!.experiences.isEmpty)
                          const Text("Aucune expérience renseignée", style: TextStyle(color: Colors.grey))
                        else
                          ...user!.experiences.asMap().entries.map((entry) {
                            int idx = entry.key;
                            var exp = entry.value;
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 20),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: _experienceItem(
                                      title: exp['title'] ?? '',
                                      company: exp['company'] ?? '',
                                      date: exp['date'] ?? '',
                                      description: exp['description'] ?? '',
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
                                    onPressed: () => userProvider.removeExperience(idx),
                                  ),
                                ],
                              ),
                            );
                          }),
                      ],
                    ),
                  ),
                

                const SizedBox(height: 30),
                  // ---------------------- SECTION FORMATION ----------------------
                  _sectionContainer(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          const Icon(Icons.school_outlined, color: Colors.purple),
                          const SizedBox(width: 10),
                          const Text("Formation",
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          const Spacer(),
                          IconButton(
                            icon: const Icon(Icons.add, color: Colors.purple),
                            onPressed: () => _showAddEducationDialog(context, userProvider),
                          ),
                        ]),
                        const SizedBox(height: 20),
                        if (user?.education == null || user!.education.isEmpty)
                          const Text("Aucune formation renseignée", style: TextStyle(color: Colors.grey))
                        else
                          ...user!.education.asMap().entries.map((entry) {
                            int idx = entry.key;
                            var edu = entry.value;
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 20),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: _experienceItem(
                                      title: edu['title'] ?? '',
                                      company: edu['company'] ?? '',
                                      date: edu['date'] ?? '',
                                      description: edu['description'] ?? '',
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete_outline, color: Colors.red, size: 20),
                                    onPressed: () => userProvider.removeEducation(idx),
                                  ),
                                ],
                              ),
                            );
                          }),
                      ],
                    ),
                  ),
                

                const SizedBox(height: 30),

                Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Préférences de recherche",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        if (user?.preferences == null || user!.preferences.isEmpty)
                          const Text("Aucune préférence", style: TextStyle(color: Colors.grey))
                        else
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: user!.preferences.map((pref) => Chip(
                              label: Text(pref),
                              onDeleted: () => userProvider.removePreference(pref),
                              deleteIconColor: Colors.red,
                            )).toList(),
                          ),
                        const SizedBox(height: 16),
                        InkWell(
                          onTap: () => _showAddPreferenceDialog(context, userProvider),
                          child: Row(
                            children: const [
                              Icon(Icons.add_circle_outline, color: Colors.purple),
                              SizedBox(width: 8),
                              Text(
                                "Ajouter une préférence",
                                style: TextStyle(
                                  color: Colors.purple,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )


                ],
              ),
            ),
          ],
        ),
      ),


    );
  }

  // ---------------------- WIDGET SECTION ----------------------
  Widget _sectionContainer({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 4),
          )
        ],
      ),
      child: child,
    );
  }

  // ---------------------- WIDGET EXPÉRIENCE ----------------------
  Widget _experienceItem({
    required String title,
    required String company,
    required String date,
    required String description,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(width: 3, height: 90, color: Colors.purple),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              const SizedBox(height: 2),
              Text(company, style: TextStyle(color: Colors.grey)),
              Text(date, style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 8),
              Text(description, style: TextStyle(fontSize: 14)),
            ],
          ),
        ),
      ],
    );
  }

  // ---------------------- WIDGET SKILL CHIP ----------------------
  Widget _skillChip(String label, UserProvider provider) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: const Color(0xFF9C27FF), width: 1.4),
        color: const Color(0xFFEEDCFF),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF9C27FF),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(width: 4),
          InkWell(
            onTap: () => provider.removeSkill(label),
            child: const Icon(Icons.close, size: 16, color: Color(0xFF9C27FF)),
          ),
        ],
      ),
    );
  }

  // ---------------------- DIALOGS ----------------------

  void _showAddSkillDialog(BuildContext context, UserProvider provider) {
    String newSkill = "";
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Ajouter une compétence"),
        content: TextField(
          onChanged: (value) => newSkill = value,
          decoration: const InputDecoration(hintText: "Flutter, Dart, Figma..."),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Annuler")),
          TextButton(
            onPressed: () {
              if (newSkill.isNotEmpty) provider.addSkill(newSkill);
              Navigator.pop(context);
            },
            child: const Text("Ajouter"),
          ),
        ],
      ),
    );
  }

  void _showAddPreferenceDialog(BuildContext context, UserProvider provider) {
    String newPref = "";
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Ajouter une préférence"),
        content: TextField(
          onChanged: (value) => newPref = value,
          decoration: const InputDecoration(hintText: "Télétravail, CDI, Lomé..."),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Annuler")),
          TextButton(
            onPressed: () {
              if (newPref.isNotEmpty) provider.addPreference(newPref);
              Navigator.pop(context);
            },
            child: const Text("Ajouter"),
          ),
        ],
      ),
    );
  }

  void _showAddExperienceDialog(BuildContext context, UserProvider provider) {
    final titleController = TextEditingController();
    final companyController = TextEditingController();
    final dateController = TextEditingController();
    final descController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Ajouter une expérience"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: titleController, decoration: const InputDecoration(labelText: "Poste")),
              TextField(controller: companyController, decoration: const InputDecoration(labelText: "Entreprise")),
              TextField(controller: dateController, decoration: const InputDecoration(labelText: "Période (ex: 2021 - 2023)")),
              TextField(controller: descController, decoration: const InputDecoration(labelText: "Description"), maxLines: 3),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Annuler")),
          TextButton(
            onPressed: () {
              if (titleController.text.isNotEmpty) {
                provider.addExperience({
                  'title': titleController.text,
                  'company': companyController.text,
                  'date': dateController.text,
                  'description': descController.text,
                });
              }
              Navigator.pop(context);
            },
            child: const Text("Ajouter"),
          ),
        ],
      ),
    );
  }

  void _showAddEducationDialog(BuildContext context, UserProvider provider) {
    final titleController = TextEditingController();
    final companyController = TextEditingController();
    final dateController = TextEditingController();
    final descController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Ajouter une formation"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: titleController, decoration: const InputDecoration(labelText: "Diplôme / Formation")),
              TextField(controller: companyController, decoration: const InputDecoration(labelText: "Établissement")),
              TextField(controller: dateController, decoration: const InputDecoration(labelText: "Période (ex: 2017 - 2019)")),
              TextField(controller: descController, decoration: const InputDecoration(labelText: "Description"), maxLines: 2),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Annuler")),
          TextButton(
            onPressed: () {
              if (titleController.text.isNotEmpty) {
                provider.addEducation({
                  'title': titleController.text,
                  'company': companyController.text,
                  'date': dateController.text,
                  'description': descController.text,
                });
              }
              Navigator.pop(context);
            },
            child: const Text("Ajouter"),
          ),
        ],
      ),
    );
  }

  void _editBasicInfo(BuildContext context, UserProvider provider) {
    final user = provider.user;
    if (user == null) return;

    final nameController = TextEditingController(text: user.name);
    final professionController = TextEditingController(text: user.profession ?? "");
    final addressController = TextEditingController(text: user.address ?? "");
    final linkedinController = TextEditingController(text: user.linkedinUrl ?? "");
    final birthDateController = TextEditingController(text: user.birthDate ?? "");

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Modifier mes infos"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: nameController, decoration: const InputDecoration(labelText: "Nom complet")),
              TextField(controller: professionController, decoration: const InputDecoration(labelText: "Profession (ex: Développeur)")),
              TextField(controller: birthDateController, decoration: const InputDecoration(labelText: "Date de naissance")),
              TextField(controller: addressController, decoration: const InputDecoration(labelText: "Adresse")),
              TextField(controller: linkedinController, decoration: const InputDecoration(labelText: "LinkedIn URL")),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Annuler")),
          TextButton(
            onPressed: () {
              provider.updateProfile(user.copyWith(
                name: nameController.text,
                profession: professionController.text,
                birthDate: birthDateController.text,
                address: addressController.text,
                linkedinUrl: linkedinController.text,
              ));
              Navigator.pop(context);
            },
            child: const Text("Enregistrer"),
          ),
        ],
      ),
    );
  }
}

Widget _preferenceRow({
  required String label,
  required String value,
  required Color valueColor,
}) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(
        label,
        style: const TextStyle(
          fontSize: 16,
          color: Colors.grey,
        ),
      ),
      Text(
        value,
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: valueColor,
        ),
      ),
    ],
  );
}

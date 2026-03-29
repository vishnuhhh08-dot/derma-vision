import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Ointment {
  final String name;
  final String buyLink;

  Ointment({required this.name, required this.buyLink});
}

class SearchOintmentPage extends StatefulWidget {
  const SearchOintmentPage({super.key});

  @override
  State<SearchOintmentPage> createState() => _SearchOintmentPageState();
}

class _SearchOintmentPageState extends State<SearchOintmentPage> {
  final TextEditingController _controller = TextEditingController();
  List<Ointment> results = [];

  // 🔥 Generate Apollo Pharmacy search link
  String apolloLink(String query) {
    return "https://www.apollopharmacy.in/search-medicines/${query.replaceAll(" ", "%20")}";
  }

  late final Map<String, List<Ointment>> diseaseOintments = {
    "acne": _generateList([
      "Benzoyl Peroxide Gel",
      "Clindamycin Gel",
      "Adapalene Gel",
      "Tretinoin Cream",
      "Azelaic Acid Cream",
      "Salicylic Acid Gel",
      "Niacinamide Cream",
      "Retino-A Cream",
      "Erythromycin Gel",
      "Doxycycline Gel",
      "Isotretinoin Cream",
      "Tea Tree Acne Gel",
      "Clindamycin Nicotinamide Gel",
      "Adapalene Benzoyl Gel",
      "Glycolic Acid Cream"
    ]),
    "eczema": _generateList([
      "Hydrocortisone Cream",
      "Betamethasone Cream",
      "Clobetasol Ointment",
      "Tacrolimus Ointment",
      "Pimecrolimus Cream",
      "Mometasone Cream",
      "Fluocinolone Cream",
      "Calamine Lotion",
      "Emollient Cream",
      "Petroleum Jelly",
      "Cetaphil Cream",
      "CeraVe Ointment",
      "Aloe Vera Gel",
      "Urea Cream",
      "Coal Tar Cream"
    ]),
    "psoriasis": _generateList([
      "Clobetasol Cream",
      "Betamethasone Cream",
      "Calcipotriol Ointment",
      "Coal Tar Ointment",
      "Salicylic Acid Ointment",
      "Tacrolimus Ointment",
      "Mometasone Cream",
      "Fluocinonide Cream",
      "Anthralin Cream",
      "Tazarotene Cream",
      "Hydrocortisone Ointment",
      "Urea Cream",
      "Vitamin D Cream",
      "Emollient Cream",
      "Dithranol Cream"
    ]),
    "fungal infection": _generateList([
      "Clotrimazole Cream",
      "Ketoconazole Cream",
      "Miconazole Cream",
      "Terbinafine Cream",
      "Luliconazole Cream",
      "Econazole Cream",
      "Sertaconazole Cream",
      "Fluconazole Cream",
      "Itraconazole Cream",
      "Tolnaftate Cream",
      "Ciclopirox Cream",
      "Naftifine Cream",
      "Amorolfine Cream",
      "Whitfield Ointment",
      "Clotrimazole Betamethasone Cream"
    ]),
    "vitiligo": _generateList([
      "Tacrolimus Ointment",
      "Pimecrolimus Cream",
      "Clobetasol Cream",
      "Betamethasone Cream",
      "Mometasone Cream",
      "Hydrocortisone Cream",
      "Calcipotriol Ointment",
      "Psoralen Cream",
      "Melgain Cream",
      "Vitiligo Herbal Cream",
      "Placentrex Gel",
      "Ruxolitinib Cream",
      "Aloe Vera Gel",
      "Vitamin D Cream",
      "Antioxidant Cream"
    ]),
    "ringworm": _generateList([
      "Clotrimazole Cream",
      "Terbinafine Cream",
      "Miconazole Cream",
      "Ketoconazole Cream",
      "Econazole Cream",
      "Luliconazole Cream",
      "Sertaconazole Cream",
      "Tolnaftate Cream",
      "Ciclopirox Cream",
      "Naftifine Cream",
      "Whitfield Ointment",
      "Clotrimazole Beclomethasone Cream",
      "Clotrimazole Neomycin Cream",
      "Amorolfine Cream",
      "Undecylenic Acid Cream"
    ]),
    "dermatitis": _generateList([
      "Hydrocortisone Cream",
      "Betamethasone Cream",
      "Clobetasol Cream",
      "Tacrolimus Ointment",
      "Pimecrolimus Cream",
      "Mometasone Cream",
      "Fluocinolone Cream",
      "Calamine Lotion",
      "Zinc Oxide Cream",
      "Emollient Moisturizer",
      "Urea Cream",
      "Coal Tar Cream",
      "Aloe Vera Gel",
      "Petroleum Jelly",
      "Antihistamine Cream"
    ]),
  };

  List<Ointment> _generateList(List<String> names) {
    return names
        .map((name) => Ointment(
              name: name,
              buyLink: apolloLink(name),
            ))
        .toList();
  }

  void searchDisease() {
    String searchText = _controller.text.toLowerCase().trim();
    setState(() {
      results = diseaseOintments[searchText] ?? [];
    });
  }

  Future<void> openLink(String url) async {
    final Uri uri = Uri.parse(url);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Search Ointments"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                hintText: "Enter skin disease (e.g., Acne)",
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: searchDisease,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: results.isEmpty
                  ? const Center(
                      child: Text(
                        "No ointments found",
                        style: TextStyle(fontSize: 16),
                      ),
                    )
                  : ListView.builder(
                      itemCount: results.length,
                      itemBuilder: (context, index) {
                        final ointment = results[index];
                        return Card(
                          elevation: 3,
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          child: ListTile(
                            leading: const Icon(
                              Icons.medication,
                              color: Colors.teal,
                              size: 40,
                            ),
                            title: Text(
                              ointment.name,
                              style: const TextStyle(
                                  fontWeight: FontWeight.w600),
                            ),
                            trailing: ElevatedButton(
                              onPressed: () {
                                openLink(ointment.buyLink);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.teal,
                              ),
                              child: const Text("Buy"),
                            ),
                          ),
                        );
                      },
                    ),
            ),
            const SizedBox(height: 10),
            const Text(
              "⚠ For educational purposes only. Please consult a dermatologist before using any medication.",
              style: TextStyle(color: Colors.red, fontSize: 12),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

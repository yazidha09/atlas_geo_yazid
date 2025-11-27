import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'models/country.dart';
import 'about_page.dart';
import 'welcome_page.dart';
import 'country_details_page.dart';

class CountriesPage extends StatefulWidget {
  const CountriesPage({super.key});

  @override
  State<CountriesPage> createState() => _CountriesPageState();
}

class _CountriesPageState extends State<CountriesPage> {
  List<Country> countries = [];
  List<Country> filteredCountries = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadCountries();
  }

  Future<void> loadCountries() async {
    try {
      // Pour l'instant, on crée une liste de pays d'exemple
      // Plus tard, vous pourrez charger depuis une API ou un fichier JSON
      setState(() {
        countries = _getSampleCountries();
        filteredCountries = countries;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  List<Country> _getSampleCountries() {
    return [
      Country(
        name: 'France',
        code: 'FR',
        flag: 'assets/images/france.png',
        capital: 'Paris',
        population: '67 millions',
        superficie: '643 801 km²',
        langues: 'Français',
      ),
      Country(
        name: 'Tunisie',
        code: 'TN',
        flag: 'assets/images/tunisie.png',
        capital: 'Tunis',
        population: '12 millions',
        superficie: '163 610 km²',
        langues: 'Arabe',
      ),
      Country(
        name: 'Brésil',
        code: 'BR',
        flag: 'assets/images/bresil.png',
        capital: 'Brasília',
        population: '215 millions',
        superficie: '8 515 767 km²',
        langues: 'Portugais',
      ),
      Country(
        name: 'Italie',
        code: 'IT',
        flag: 'assets/images/italie.png',
        capital: 'Rome',
        population: '59 millions',
        superficie: '301 340 km²',
        langues: 'Italien',
      ),
      Country(
        name: 'Canada',
        code: 'CA',
        flag: 'assets/images/canada.png',
        capital: 'Ottawa',
        population: '39 millions',
        superficie: '9 984 670 km²',
        langues: 'Anglais',
      ),
      Country(
        name: 'Australie',
        code: 'AU',
        flag: 'assets/images/australie.png',
        capital: 'Canberra',
        population: '26 millions',
        superficie: '7 692 024 km²',
        langues: 'Anglais',
      ),
      Country(
        name: 'Allemagne',
        code: 'DE',
        flag: 'assets/images/allemagne.png',
        capital: 'Berlin',
        population: '84 millions',
        superficie: '357 022 km²',
        langues: 'Allemand',
      ),
      Country(
        name: 'Espagne',
        code: 'ES',
        flag: 'assets/images/espagne.png',
        capital: 'Madrid',
        population: '47 millions',
        superficie: '505 990 km²',
        langues: 'Espagnol',
      ),
      Country(
        name: 'Afrique du Sud',
        code: 'ZA',
        flag: 'assets/images/afrique_du_sud.png',
        capital: 'Pretoria',
        population: '60 millions',
        superficie: '1 219 090 km²',
        langues: 'Afrikaans',
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Liste des Pays'),
        backgroundColor: const Color(0xFF1E2837),
        foregroundColor: Colors.white,
      ),
      drawer: _buildDrawer(),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: filteredCountries.length,
              itemBuilder: (context, index) {
                final country = filteredCountries[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    vertical: 4,
                    horizontal: 8,
                  ),
                  elevation: 2,
                  child: InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              CountryDetailsPage(country: country),
                        ),
                      );
                    },
                    child: ListTile(
                      leading: Hero(
                        tag: 'flag_${country.code}',
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: _buildCountryFlag(country),
                        ),
                      ),
                      title: Text(
                        country.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                        ),
                      ),
                      subtitle: Text(
                        country.capital,
                        style: TextStyle(color: Colors.grey[600], fontSize: 14),
                      ),
                      trailing: Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: Colors.blue[300],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFF1E2837)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2196F3),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.public,
                    size: 40,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Atlas Géographique',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home, color: Color(0xFF2196F3)),
            title: const Text('Accueil'),
            onTap: () {
              Navigator.pop(context); // Fermer le drawer
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const WelcomePage()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.info, color: Color(0xFF2196F3)),
            title: const Text('À propos'),
            onTap: () {
              Navigator.pop(context); // Fermer le drawer
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AboutPage()),
              );
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.exit_to_app, color: Colors.red),
            title: const Text('Quitter'),
            onTap: () {
              _showExitDialog();
            },
          ),
        ],
      ),
    );
  }

  void _showExitDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Quitter l\'application'),
          content: const Text('Voulez-vous vraiment quitter l\'application ?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Fermer le dialog
              },
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () {
                SystemNavigator.pop(); // Quitter l'application
              },
              child: const Text('Quitter', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  Widget _buildCountryFlag(Country country) {
    try {
      return Image.asset(
        country.flag,
        width: 50,
        height: 35,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return Container(
            width: 50,
            height: 35,
            color: Colors.grey[300],
            child: const Icon(Icons.flag, size: 20),
          );
        },
      );
    } catch (e) {
      return Container(
        width: 50,
        height: 35,
        color: Colors.grey[300],
        child: const Icon(Icons.flag, size: 20),
      );
    }
  }
}

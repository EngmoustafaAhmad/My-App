import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:start/main.dart';
import 'package:start/screens/about.dart';
import 'package:start/screens/contact.dart';
import 'package:start/screens/home.dart';
import 'package:start/screens/projects.dart';
import 'package:start/screens/cerificates.dart';
import 'package:start/theme/theme_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final List<Widget> _pages = [
    const Home(),
    const About(),
    const Cerificates(),
    const Projects(),
    const Contact()
  ];

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final translateProvider = Provider.of<TranslateProvider>(context);
    return Scaffold(
      drawer: Drawer(
        child: Column(
          children: [
            const UserAccountsDrawerHeader(
              currentAccountPicture: CircleAvatar(
              backgroundImage: AssetImage("assets/m2.jpg"),
              ),
              accountName: Text("Moustafa"),
              accountEmail: Text("******@gmil.com"),
            ),
            ListTile(
              title: const Text("Home"),
              leading: const Icon(Icons.home),
              onTap: () {},
            ),
            InkWell(
              onTap: () {
                translateProvider.toggleLanguage();
              },
              child: Container(
                child: Padding(
                  padding: const EdgeInsets.only(right: 10, bottom: 12, top: 12),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Row(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(left: 16, right: 12),
                            child: Icon(Icons.translate),
                          ),
                          Text(
                            "Translate",
                            style: TextStyle(
                              fontSize: 22,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.blue.shade200,
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          child: Text(
                            translateProvider.isArabic ? "EN" : "AR",
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            ListTile(
              title: const Text("Help"),
              leading: const Icon(Icons.help),
              onTap: () {},
            ),
          ],
        ),
      ),
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Transform.scale(
              scale: 0.8,
              child: Switch(
                value: themeProvider.isDarkMode,
                onChanged: (value) => themeProvider.toggleTheme(),
                inactiveTrackColor: Colors.black,
              ),
            ),
          ),
        ],
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_sharp), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "About"),
          BottomNavigationBarItem(icon: Icon(Icons.window), label: "Certificates"),
          BottomNavigationBarItem(icon: Icon(Icons.work), label: "Projects"),
          BottomNavigationBarItem(icon: Icon(Icons.contact_emergency_sharp), label: "Contact"),
        ],
      ),
    );
  }
}

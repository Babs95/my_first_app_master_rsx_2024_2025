import 'package:flutter/material.dart';
import 'package:my_first_app_master_rsx_2024_2025/views/screen/home_screen.dart';
import 'package:my_first_app_master_rsx_2024_2025/views/screen/profil_screen.dart';
import 'package:my_first_app_master_rsx_2024_2025/views/screen/settings_screen.dart';

class WidgetTree extends StatefulWidget {
  const WidgetTree({super.key});

  @override
  State<WidgetTree> createState() => _WidgetTreeState();
}

class _WidgetTreeState extends State<WidgetTree> {
  int selectedIndex = 0;
  List<Widget> pages = [
    HomeScreen(),
    ProfilScreen(),
    SettingScreen()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          "",
        ),
        leading: Icon(Icons.add_business),
        actions: [
          Icon(
            Icons.perm_contact_cal,
            color: Colors.deepOrange,
            size: 30,
          ),
          Icon(Icons.zoom_in)
        ],
      ),
      body: Center(
        child: pages[selectedIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white54,
        unselectedItemColor: Colors.black87,
        selectedItemColor: Colors.blue,
        currentIndex: selectedIndex,
        onTap: (value){
          setState(() {
            selectedIndex = value;
          });
        },
        items: [
          BottomNavigationBarItem(
              icon: Icon(
                selectedIndex == 0 ? Icons.home : Icons.home_outlined,
                size: 30,
              ),
              label: "Accueil"
          ),
          BottomNavigationBarItem(
              icon: Icon(
                selectedIndex == 1 ? Icons.person : Icons.person_2_outlined,
                size: 30,
              ),
              label: "Profil"
          ),
          BottomNavigationBarItem(
              icon: Icon(
                selectedIndex == 2 ? Icons.settings : Icons.settings_outlined,
                size: 30,
              ),
              label: "Paramètres"
          )
        ],
      ),
    );
  }
}
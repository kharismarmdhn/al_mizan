import 'package:flutter/material.dart';
import 'dashboard_page.dart';
import 'add_note_page.dart';
import 'settings_page.dart';

class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  int _selectedIndex = 0;
  
  Key _dashboardKey = UniqueKey();

  void _onItemTapped(int index) async {
    if (index == 2) {
      final result = await Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const AddNotePage()),
      );

      if (result == true) {
        setState(() {
          _dashboardKey = UniqueKey(); 
          _selectedIndex = 0; 
        });
      }
    } else {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      DashboardPage(key: _dashboardKey),
      const Center(child: Text("Halaman Riwayat")),
      const SizedBox.shrink(),
      const Center(child: Text("Halaman Statistik")),
      const SettingsPage(),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.shifting,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        showUnselectedLabels: false,
        items: [
          const BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Home', backgroundColor: Color(0xFF4B3586)),
          const BottomNavigationBarItem(icon: Icon(Icons.list_alt), activeIcon: Icon(Icons.list_alt_rounded), label: 'Riwayat', backgroundColor: Color(0xFF6A4BC6)),
          BottomNavigationBarItem(icon: Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2)), child: const Icon(Icons.add, color: Colors.white)), label: 'Tambah', backgroundColor: const Color(0xFFBEB80B)),
          const BottomNavigationBarItem(icon: Icon(Icons.pie_chart_outline), activeIcon: Icon(Icons.pie_chart), label: 'Statistik', backgroundColor: Color(0xFF362858)),
          const BottomNavigationBarItem(icon: Icon(Icons.settings_outlined), activeIcon: Icon(Icons.settings), label: 'Akun', backgroundColor: Color(0xFF241A3E)),
        ],
      ),
    );
  }
}
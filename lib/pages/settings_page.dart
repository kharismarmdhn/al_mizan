import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/auth_service.dart';
import 'kalkulator_riba_page.dart'; 

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String _userName = '';
  String _userRole = '';

  @override
  void initState() {
    super.initState();
    _loadUserProfile();
  }

  void _loadUserProfile() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _userName = prefs.getString('user_nama') ?? 'Pengguna';
      _userRole = prefs.getString('user_role') ?? 'User';
    });
  }

  void _handleLogout(BuildContext context) async {
    final authService = AuthService();
    await authService.logout();
    if (mounted) {
      Navigator.pushNamedAndRemoveUntil(context, '/start', (route) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE),
      appBar: AppBar(
        title: const Text("Akun Saya"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Profil Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10)],
              ),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundImage: AssetImage('assets/images/profile-cropped.png'),
                  ),
                  const SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(_userName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      Text(_userRole, style: const TextStyle(color: Colors.grey)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            //kalkulator riba
            const Align(alignment: Alignment.centerLeft, child: Text("Fitur Islami", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.deepPurple))),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15)),
              child: Column(
                children: [
                  // ITEM 
                  ListTile(
                    leading: Container(padding:const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.deepPurple[50], borderRadius: BorderRadius.circular(8)), child: const Icon(Icons.calculate_outlined, color: Colors.deepPurple)),
                    title: const Text("Kalkulator Cek Riba", style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: const Text("Hitung selisih bayar pinjaman"),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                    onTap: () {
                      // NAVIGASI
                      Navigator.push(context, MaterialPageRoute(builder: (context) => const KalkulatorRibaPage()));
                    },
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 30),
            // logout
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () => _handleLogout(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red[50],
                  foregroundColor: Colors.red,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                icon: const Icon(Icons.logout),
                label: const Text("Keluar Aplikasi"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
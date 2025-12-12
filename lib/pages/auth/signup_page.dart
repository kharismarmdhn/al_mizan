import 'package:flutter/material.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  void _handleRegister() async {
    // Pura-pura loading
    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1)); 
    setState(() => _isLoading = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Akun berhasil dibuat! Silakan Login.'), backgroundColor: Colors.green),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color logoColor = Color(0xFFBEB80B);
    const Color topColor = Color(0xFF4B3586);
    const Color bottomColor = Color(0xFF241A3E);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [topColor, bottomColor],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(40.0),
            child: Column(
              children: [
                Image.asset('assets/images/logo_almizan.png', height: 60, color: logoColor),
                const SizedBox(height: 50),
                Container(
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                  child: Column(
                    children: [
                      const Text('Sign Up', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'Inter')),
                      const SizedBox(height: 20),
                      TextFormField(controller: _namaController, decoration: const InputDecoration(labelText: 'Nama', prefixIcon: Icon(Icons.person))),
                      const SizedBox(height: 15),
                      TextFormField(controller: _emailController, decoration: const InputDecoration(labelText: 'Email', prefixIcon: Icon(Icons.email))),
                      const SizedBox(height: 15),
                      TextFormField(controller: _passwordController, obscureText: true, decoration: const InputDecoration(labelText: 'Password', prefixIcon: Icon(Icons.lock))),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed: _isLoading ? null : _handleRegister,
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple, minimumSize: const Size(double.infinity, 50), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
                        child: _isLoading ? const CircularProgressIndicator(color: Colors.white) : const Text('Buat Akun', style: TextStyle(color: Colors.white, fontSize: 18)),
                      ),
                      const SizedBox(height: 15),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text("Sudah punya akun? "),
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Masuk', style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
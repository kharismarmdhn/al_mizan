import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController _controller = PageController();
  int _currentIndex = 0;

  //warna
  final Color logoColor = const Color(0xFFBEB80B); 
  final Color topColor = const Color(0xFF4B3586);
  final Color bottomColor = const Color(0xFF241A3E);

  List<Widget> _buildPageIndicator() {
    List<Widget> list = [];
    for (int i = 0; i < 3; i++) {
      list.add(i == _currentIndex ? _indicator(true) : _indicator(false));
    }
    return list;
  }

  Widget _indicator(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      margin: const EdgeInsets.symmetric(horizontal: 8.0),
      height: 8.0,
      width: isActive ? 24.0 : 8.0, 
      decoration: BoxDecoration(
        //slider
        color: isActive ? logoColor : Colors.white.withOpacity(0.5),
        borderRadius: const BorderRadius.all(Radius.circular(12)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [topColor, bottomColor],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 50),
              //spacer
              const Spacer(),

             //kotak logo
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // A. LOGO
                  Image.asset(
                    'assets/images/logo_almizan.png',
                    height: 100, 
                    color: logoColor,
                    errorBuilder: (ctx, err, stack) => Icon(Icons.account_balance, size: 100, color: logoColor),
                  ),
                  
                  const SizedBox(height: 50),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'Welcome to ',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Inter',
                        ),
                      ),
                      Text(
                        'Al-Mizan!',
                        style: TextStyle(
                          color: logoColor,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Inter',
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 100),

                  SizedBox(
                    height: 120, // Tinggi area teks
                    child: PageView(
                      controller: _controller,
                      onPageChanged: (int page) {
                        setState(() {
                          _currentIndex = page;
                        });
                      },
                      children: const [
                        // Slide 1
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 40.0),
                          child: Column(
                            children: [
                              Text(
                                "Jaga Harta, Jaga Amanah",
                                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Rezeki bukan sekadar angka, tapi titipan yang harus dijaga keberkahannya.",
                                style: TextStyle(color: Colors.white70, fontSize: 14),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                        // Slide 2
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 40.0),
                          child: Column(
                            children: [
                              Text(
                                "Hindari Riba",
                                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Gunakan fitur Kalkulator kami untuk memastikan transaksimu aman.",
                                style: TextStyle(color: Colors.white70, fontSize: 14),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                        // Slide 3
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 40.0),
                          child: Column(
                            children: [
                              Text(
                                "Mulai Hijrah Finansial",
                                style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                                textAlign: TextAlign.center,
                              ),
                              SizedBox(height: 10),
                              Text(
                                "Mari atur keuangan dengan disiplin dan sesuai prinsip syariah.",
                                style: TextStyle(color: Colors.white70, fontSize: 14),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const Spacer(),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: _buildPageIndicator(),
              ),

              const SizedBox(height: 40),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                      onPressed: () async {
                        final prefs = await SharedPreferences.getInstance();
                        await prefs.setBool('seenOnboarding', true);
                        if (mounted) Navigator.pushReplacementNamed(context, '/start');
                      },
                      child: const Text("Lewati", style: TextStyle(color: Colors.white70, fontSize: 16)),
                    ),
                    ElevatedButton(
                      onPressed: () async {
                        if (_currentIndex == 2) {
                          final prefs = await SharedPreferences.getInstance();
                          await prefs.setBool('seenOnboarding', true);
                          if (mounted) Navigator.pushReplacementNamed(context, '/start');
                        } else {
                          _controller.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.easeIn);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white, 
                        shape: const CircleBorder(),
                        padding: const EdgeInsets.all(16),
                      ),
                      child: Icon(Icons.arrow_forward, color: topColor),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
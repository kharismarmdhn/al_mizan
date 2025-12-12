import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/catatan.dart';
import '../models/video.dart';
import '../services/api_service.dart';
import '../services/youtube_services.dart';
import 'video_list_page.dart';

// Format Rupiah
final currencyFormatter = NumberFormat.currency(
  locale: 'id_ID', 
  symbol: '', 
  decimalDigits: 0
);

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final ApiService _apiService = ApiService();
  late Future<List<Catatan>> _catatanFuture;
  late Future<List<Video>> _videoFuture;
  
  String _userName = 'Pengguna';
  String _filter = 'Semua';

  @override
  void initState() {
    super.initState();
    _loadUser();
    _loadData();
  }

  void _loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _userName = prefs.getString('user_nama') ?? 'Kharisma';
    });
  }

  void _loadData() {
    setState(() {
      _catatanFuture = _apiService.getCatatan();
      _videoFuture = YoutubeService.fetchCuratedVideos();
    });
  }

  double _calculateTotalBalance(List<Catatan> data) {
    double balance = 0.0;
    for (var catatan in data) {
      String jenis = catatan.jenis.toLowerCase().trim();
      
      if (jenis == 'pemasukan') {
        balance += catatan.nominal;
      } else {
        balance -= catatan.nominal;
      }
    }
    return balance;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            const CircleAvatar(backgroundImage: AssetImage('assets/images/profile-cropped.png')), 
            const SizedBox(width: 10),
            Text("Halo, $_userName", style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async { _loadData(); },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FutureBuilder<List<Catatan>>(
                future: _catatanFuture,
                builder: (context, snapshot) {
                  double total = 0;
                  if (snapshot.hasData) {
                    total = _calculateTotalBalance(snapshot.data!);
                  }
                  
                  return Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: const Color(0xFF241A3E), 
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF241A3E).withOpacity(0.4),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        )
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Saldo Total', style: TextStyle(color: Colors.white70)),
                        Row(
                          children: [
                            const Text('Rp ', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                            Text(currencyFormatter.format(total), 
                              style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                          ],
                        ),
                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _filterBtn('Tunai', Icons.money),
                            _filterBtn('Bank', Icons.credit_card),
                            _filterBtn('Simpan', Icons.wallet),
                          ],
                        )
                      ],
                    ),
                  );
                },
              ),
              
              const SizedBox(height: 24),
              
              // SECTION VIDEO
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Kajian Keuangan', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  GestureDetector(
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const VideoListPage())),
                    child: const Text('Lihat Semua', style: TextStyle(color: Colors.blue)),
                  )
                ],
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 160,
                child: FutureBuilder<List<Video>>(
                  future: _videoFuture,
                  builder: (context, snapshot) {
                    if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
                    return ListView(
                      scrollDirection: Axis.horizontal,
                      children: snapshot.data!.take(10).map((v) => GestureDetector(
                        onTap: () async {
                           final uri = Uri.parse('https://www.youtube.com/watch?v=${v.videoId}');
                           await launchUrl(uri, mode: LaunchMode.externalApplication);
                        },
                        child: Container(
                          width: 220, margin: const EdgeInsets.only(right: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            image: DecorationImage(image: NetworkImage(v.thumbnailUrl), fit: BoxFit.cover),
                          ),
                          child: const Center(child: Icon(Icons.play_circle_fill, color: Colors.white, size: 40)),
                        ),
                      )).toList(),
                    );
                  },
                ),
              ),

              const SizedBox(height: 24),
              
              // SECTION LIST TRANSAKSI
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Transaksi ($_filter)', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  if(_filter != 'Semua') 
                    GestureDetector(onTap: () => setState(() => _filter = 'Semua'), child: const Text('Reset', style: TextStyle(color: Colors.red))),
                ],
              ),
              const SizedBox(height: 10),
              FutureBuilder<List<Catatan>>(
                future: _catatanFuture,
                builder: (context, snapshot) {
                  if (!snapshot.hasData || snapshot.data!.isEmpty) return const Center(child: Text("Belum ada data"));
                  
                  var list = snapshot.data!;
                  if (_filter != 'Semua') {
                    list = list.where((item) => item.metode == _filter).toList();
                  }
                  // Sort Terbaru
                  list.sort((a, b) => b.tanggal.compareTo(a.tanggal));

                  return Column(
                    children: list.map((c) {
                      bool isMasuk = c.jenis.toLowerCase().contains('pemasukan');
                      return Card(
                        margin: const EdgeInsets.only(bottom: 10),
                        child: ListTile(
                          leading: Icon(
                            isMasuk ? Icons.arrow_downward : Icons.arrow_upward, 
                            color: isMasuk ? Colors.green : Colors.red
                          ),
                          title: Text(c.judul, style: const TextStyle(fontWeight: FontWeight.bold)),
                          subtitle: Text("${c.metode} • ${DateFormat('dd MMM').format(c.tanggal)}"),
                          trailing: Text(
                            "Rp ${currencyFormatter.format(c.nominal)}", 
                            style: TextStyle(
                              color: isMasuk ? Colors.green : Colors.red, 
                              fontWeight: FontWeight.bold
                            )
                          ),
                        ),
                      );
                    }).toList(),
                  );
                },
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _filterBtn(String label, IconData icon) {
    bool active = _filter == label;
    return GestureDetector(
      onTap: () => setState(() => _filter = label),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: active ? Colors.white : Colors.white.withOpacity(0.2),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(children: [
          Icon(icon, color: active ? Colors.blue : Colors.white, size: 18),
          const SizedBox(width: 5),
          Text(label, style: TextStyle(color: active ? Colors.blue : Colors.white, fontWeight: FontWeight.bold))
        ]),
      ),
    );
  }
}
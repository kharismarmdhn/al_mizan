import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class KalkulatorRibaPage extends StatefulWidget {
  const KalkulatorRibaPage({super.key});

  @override
  State<KalkulatorRibaPage> createState() => _KalkulatorRibaPageState();
}

class _KalkulatorRibaPageState extends State<KalkulatorRibaPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _pokokController = TextEditingController();
  final TextEditingController _totalBayarController = TextEditingController();
  
  double _ribaAmount = 0;
  bool _hasCalculated = false;
  final currencyFormatter = NumberFormat.currency(locale: 'id_ID', symbol: 'Rp ', decimalDigits: 0);

  void _hitungRiba() {
    if (_formKey.currentState!.validate()) {

      String cleanPokok = _pokokController.text.replaceAll(RegExp(r'[^0-9]'), '');
      String cleanTotal = _totalBayarController.text.replaceAll(RegExp(r'[^0-9]'), '');

      double pokok = double.parse(cleanPokok);
      double totalBayar = double.parse(cleanTotal);

      setState(() {
        // Rumus Riba 
        _ribaAmount = totalBayar - pokok;
        _hasCalculated = true;
      });
       FocusScope.of(context).unfocus();
    }
  }

  @override
  void dispose() {
    _pokokController.dispose();
    _totalBayarController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FE),
      appBar: AppBar(
        title: const Text("Kalkulator Cek Riba"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // 
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Cek Kelebihan Pembayaran",
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 20),
                      const Text("Dana yang Diterima (Pokok)", style: TextStyle(fontWeight: FontWeight.w500)),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _pokokController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: 'Contoh: 10000000',
                          prefixIcon: const Icon(Icons.monetization_on_outlined),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                          filled: true,
                          fillColor: Colors.grey[50],
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'Harus diisi';
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      const Text("Total yang Harus Dibayar (Cicilan x Bulan)", style: TextStyle(fontWeight: FontWeight.w500)),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _totalBayarController,
                        keyboardType: TextInputType.number,
                        decoration: InputDecoration(
                          hintText: 'Contoh: 12000000',
                          prefixIcon: const Icon(Icons.payments_outlined),
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                          filled: true,
                          fillColor: Colors.grey[50],
                        ),
                         validator: (value) {
                          if (value == null || value.isEmpty) return 'Harus diisi';
                          return null;
                        },
                      ),
                      const SizedBox(height: 25),

                      // TOMBOL HITUNG
                      SizedBox(
                        width: double.infinity,
                        height: 50,
                        child: ElevatedButton(
                          onPressed: _hitungRiba,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepPurple,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          child: const Text("HITUNG SEKARANG", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // --- HASIL PERHITUNGAN ---
            if (_hasCalculated)
              AnimatedOpacity(
                duration: const Duration(milliseconds: 500),
                opacity: _hasCalculated ? 1.0 : 0.0,
                child: Column(
                  children: [
                    if (_ribaAmount > 0)
                      _buildResultCard(
                        icon: Icons.warning_amber_rounded,
                        color: Colors.red,
                        title: "Terdeteksi Kelebihan (Riba)",
                        amount: _ribaAmount,
                        message: "Ada kelebihan pembayaran dari pokok yang diterima. Hati-hati, ini adalah Riba.",
                      )
                    else if (_ribaAmount == 0)
                      _buildResultCard(
                        icon: Icons.check_circle_outline,
                        color: Colors.green,
                        title: "Tanpa Kelebihan",
                        amount: _ribaAmount,
                        message: "Total bayar sama dengan pokok. Insya Allah aman dari Riba (Qardh Hasan).",
                      )
                    else
                      _buildResultCard( 
                        icon: Icons.info_outline,
                        color: Colors.blue,
                        title: "Bayar Kurang dari Pokok?",
                        amount: _ribaAmount,
                        message: "Total bayar lebih kecil dari pokok. Pastikan data yang dimasukkan benar.",
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultCard({required IconData icon, required Color color, required String title, required double amount, required String message}) {
    return Card(
      color: color.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: color.withOpacity(0.5), width: 1.5),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(icon, size: 50, color: color),
            const SizedBox(height: 10),
            Text(title, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
            const SizedBox(height: 15),
            Text(
              currencyFormatter.format(amount.abs()),
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: color),
            ),
            const SizedBox(height: 15),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }
}
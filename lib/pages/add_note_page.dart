import 'package:flutter/material.dart';
import '../models/catatan.dart';
import '../services/api_service.dart';

class AddNotePage extends StatefulWidget {
  const AddNotePage({super.key});

  @override
  State<AddNotePage> createState() => _AddNotePageState();
}

class _AddNotePageState extends State<AddNotePage> {
  final _formKey = GlobalKey<FormState>();
  
  final TextEditingController _judulController = TextEditingController();
  final TextEditingController _nominalController = TextEditingController();

  String _jenis = 'Pemasukan'; // Default
  String _metode = 'Tunai';
  String _kategori = 'Lainnya';
  bool _isLoading = false;

  final List<String> _kategoriList = ['Makan', 'Transportasi', 'Belanja', 'Tagihan', 'Gaji', 'Utang', 'Lainnya'];
  final List<String> _metodeList = ['Tunai', 'Bank', 'Simpan'];

  Future<void> _submitData() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      
      final newCatatan = Catatan(
        id: DateTime.now().millisecondsSinceEpoch.toString(), 
        judul: _judulController.text,
        nominal: double.parse(_nominalController.text),
        jenis: _jenis,
        kategori: _kategori,
        metode: _metode,
        tanggal: DateTime.now(),
      );

      final apiService = ApiService();
      bool success = await apiService.addCatatan(newCatatan);
      
      setState(() => _isLoading = false);

      if (success && mounted) {
        Navigator.pop(context, true); 
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Data Tersimpan!')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Transaksi"), backgroundColor: Colors.deepPurple, foregroundColor: Colors.white),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              DropdownButtonFormField(
                value: _jenis,
                decoration: const InputDecoration(labelText: 'Jenis', border: OutlineInputBorder()),
                items: ['Pemasukan', 'Pengeluaran'].map((e)=>DropdownMenuItem(value: e, child: Text(e))).toList(),
                onChanged: (v) => setState(() => _jenis = v as String),
              ),
              const SizedBox(height: 15),
              DropdownButtonFormField(
                value: _metode,
                decoration: const InputDecoration(labelText: 'Metode', border: OutlineInputBorder()),
                items: _metodeList.map((e)=>DropdownMenuItem(value: e, child: Text(e))).toList(),
                onChanged: (v) => setState(() => _metode = v as String),
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _nominalController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Nominal (Rp)', border: OutlineInputBorder()),
                validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 15),
              DropdownButtonFormField(
                value: _kategori,
                decoration: const InputDecoration(labelText: 'Kategori', border: OutlineInputBorder()),
                items: _kategoriList.map((e)=>DropdownMenuItem(value: e, child: Text(e))).toList(),
                onChanged: (v) => setState(() => _kategori = v as String),
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _judulController,
                decoration: const InputDecoration(labelText: 'Judul Catatan', border: OutlineInputBorder()),
                validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _submitData,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
                  child: _isLoading ? const CircularProgressIndicator(color: Colors.white) : const Text('SIMPAN', style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/google_sheets_service.dart';
import '../services/imgbb_service.dart';
import 'kayitlar_ekrani.dart';

class FormEkrani extends StatefulWidget {
  const FormEkrani({super.key});

  @override
  State<FormEkrani> createState() => _FormEkraniState();
}

class _FormEkraniState extends State<FormEkrani> {
  final _adController = TextEditingController();
  final _emailController = TextEditingController();
  final _telefonController = TextEditingController(); // Telefon eklendi
  
  bool _isLoading = false;
  XFile? _selectedImage;
  final ImagePicker _picker = ImagePicker();

  final GoogleSheetsService _sheetsService = GoogleSheetsService();
  final ImgBBService _imgBBService = ImgBBService();

  @override
  void dispose() {
    _adController.dispose();
    _emailController.dispose();
    _telefonController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
      if (image != null) {
        setState(() => _selectedImage = image);
      }
    } catch (e) {
      _showSnack('Resim seçilemedi: $e', isError: true);
    }
  }

  Future<void> _saveData() async {
    if (_adController.text.isEmpty || 
        _emailController.text.isEmpty ||
        _telefonController.text.isEmpty) { // Telefon kontrolü
      _showSnack('Lütfen tüm alanları doldurun.', isError: true);
      return;
    }

    setState(() => _isLoading = true);

    try {
      // 1. Resmi Yükle (Varsa)
      String imageUrl = '';
      if (_selectedImage != null) {
        final url = await _imgBBService.uploadImage(File(_selectedImage!.path));
        imageUrl = url ?? '';
      }

      // 2. Google Sheets'e Kaydet
      await _sheetsService.appendRow([
        _adController.text,
        _emailController.text,
        _telefonController.text, // Telefon eklendi
        imageUrl,
      ]);

      _showSnack('Kayıt Başarılı!');
      _formuTemizle();
      
    } catch (e) {
      _showSnack('Hata oluştu: $e', isError: true);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  Future<void> _verileriGoster() async {
    setState(() => _isLoading = true);
    try {
      final data = await _sheetsService.readData();
      if (!mounted) return;
      
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => KayitlarEkrani(veriler: data)),
      );
    } catch (e) {
      _showSnack('Veriler okunamadı: $e', isError: true);
    } finally {
      setState(() => _isLoading = false);
    }
  }

  void _formuTemizle() {
    _adController.clear();
    _emailController.clear();
    _telefonController.clear();
    setState(() => _selectedImage = null);
  }

  void _showSnack(String message, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? Colors.red : Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Google Sheets Formu')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.table_chart_outlined, size: 64, color: Colors.blue),
            const SizedBox(height: 24),
            TextField(
              controller: _adController,
              decoration: const InputDecoration(
                labelText: 'Ad Soyad',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'E-posta',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
            ),
            const SizedBox(height: 16),
             TextField(
              controller: _telefonController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Telefon No',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.phone),
              ),
            ),
            const SizedBox(height: 24),
            _buildImagePicker(),
            const SizedBox(height: 32),
            _isLoading 
              ? const Center(child: CircularProgressIndicator())
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ElevatedButton.icon(
                      onPressed: _saveData,
                      icon: const Icon(Icons.save),
                      label: const Text('KAYDET'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(16),
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: _verileriGoster,
                      icon: const Icon(Icons.list),
                      label: const Text('KAYITLARI GÖSTER'),
                      style: OutlinedButton.styleFrom(padding: const EdgeInsets.all(16)),
                    ),
                  ],
                ),
          ],
        ),
      ),
    );
  }

  Widget _buildImagePicker() {
    if (_selectedImage != null) {
      return Stack(
        alignment: Alignment.topRight,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.file(
              File(_selectedImage!.path),
              height: 200,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          IconButton(
            onPressed: () => setState(() => _selectedImage = null),
            icon: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.close, color: Colors.red),
            ),
          )
        ],
      );
    }
    return InkWell(
      onTap: _pickImage,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 150,
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[400]!),
        ),
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_a_photo, size: 40, color: Colors.grey),
            SizedBox(height: 8),
            Text('Resim Ekle (İsteğe Bağlı)', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

import 'dart:convert';
import 'package:flutter/material.dart';

class KayitlarEkrani extends StatelessWidget {
  final List<List<String>> veriler;

  const KayitlarEkrani({super.key, required this.veriler});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kayıtlı Veriler'),
      ),
      body: veriler.isEmpty 
        ? const Center(child: Text('Görüntülenecek veri yok.'))
        : ListView.builder(
          itemCount: veriler.length,
          itemBuilder: (context, index) {
            final adSoyad = veriler[index][0];
            final email = veriler[index][1];
            final telefon = veriler[index][2];
            final resimUrl = veriler[index].length > 3 ? veriler[index][3] : '';

            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: ListTile(
                leading: _buildAvatar(resimUrl, adSoyad),
                title: Text(
                  adSoyad,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(email),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  _showDetaylar(context, adSoyad, email, telefon, resimUrl);
                },
              ),
            );
          },
        ),
    );
  }

  Widget _buildAvatar(String resimUrl, String adSoyad) {
    // 1. Resim yoksa baş harfler
    if (resimUrl.isEmpty) {
      return CircleAvatar(
        radius: 25,
        child: Text(adSoyad.isNotEmpty ? adSoyad[0].toUpperCase() : '?'),
      );
    }
    
    // 2. Base64 ise
    if (resimUrl.startsWith('data:')) {
      try {
        final base64Data = base64Decode(resimUrl.split(',')[1]);
        return CircleAvatar(
          radius: 25,
          backgroundImage: MemoryImage(base64Data),
        );
      } catch (e) {
        return const CircleAvatar(radius: 25, child: Icon(Icons.error));
      }
    }

    // 3. HTTP URL ise (Network)
    return CircleAvatar(
      radius: 25,
      backgroundImage: NetworkImage(resimUrl),
      onBackgroundImageError: (_, __) {}, // Hata olursa sessizce geç
    );
  }

  void _showDetaylar(BuildContext context, String adSoyad, String email, String telefon, String resimUrl) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(adSoyad),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
               _buildBuyukResim(resimUrl),
               const SizedBox(height: 20),
               _buildBilgiSatiri(Icons.email, 'E-posta', email),
               const SizedBox(height: 10),
               _buildBilgiSatiri(Icons.phone, 'Telefon', telefon),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Kapat'),
          ),
        ],
      ),
    );
  }

  Widget _buildBuyukResim(String resimUrl) {
    if (resimUrl.isEmpty) return const SizedBox.shrink();

    ImageProvider imageProvider;
    if (resimUrl.startsWith('data:')) {
       imageProvider = MemoryImage(base64Decode(resimUrl.split(',')[1]));
    } else {
       imageProvider = NetworkImage(resimUrl);
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Image(image: imageProvider, height: 200, fit: BoxFit.cover),
    );
  }

  Widget _buildBilgiSatiri(IconData icon, String baslik, String icerik) {
    return Row(
      children: [
        Icon(icon, color: Colors.blueGrey, size: 20),
        const SizedBox(width: 10),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: const TextStyle(color: Colors.black),
              children: [
                TextSpan(text: '$baslik: ', style: const TextStyle(fontWeight: FontWeight.bold)),
                TextSpan(text: icerik),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

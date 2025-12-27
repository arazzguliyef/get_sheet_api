import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

class ImgBBService {
  late final String _apiKey;

  ImgBBService() {
    _apiKey = dotenv.env['IMGBB_API_KEY'] ?? '';
  }

  Future<String?> uploadImage(File imageFile) async {
    try {
      final bytes = await imageFile.readAsBytes();
      final base64String = base64Encode(bytes);

      // API Key boşsa, sadece base64 string döndürelim (fallback)
      if (_apiKey.isEmpty) {
        return 'data:image/jpeg;base64,$base64String';
      }

      final response = await http.post(
        Uri.parse('https://api.imgbb.com/1/upload'),
        body: {
          'key': _apiKey,
          'image': base64String,
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success'] == true) {
          return data['data']['url']; 
        }
      }
      
      // Hata durumunda base64 döndür
      return 'data:image/jpeg;base64,$base64String';
    } catch (e) {
      print('ImgBB Upload Error: $e');
      return null;
    }
  }
}

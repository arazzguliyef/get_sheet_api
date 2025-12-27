import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart'; // DotEnv import
import 'screens/form_ekrani.dart';

void main() async {
  // DotEnv'i yükle
  // Eğer .env dosyası bulunamazsa varsayılan değerler veya hata yönetimi eklenebilir.
  try {
    await dotenv.load(fileName: ".env");
  } catch (e) {
    print("UYARI: .env dosyası bulunamadı. Lütfen .env.example dosyasını .env olarak kopyalayın.");
  }
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Google Sheets Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.grey[100],
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.blue, width: 2),
          ),
        ),
      ),
      home: const FormEkrani(),
    );
  }
}
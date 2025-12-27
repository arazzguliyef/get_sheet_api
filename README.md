# 📊 Flutter Google Sheets API App

Bu modern Flutter uygulaması, kullanıcıların girdiği verileri (Ad, Email, Telefon ve **Resim**) doğrudan bir **Google E-Tablosuna (Google Sheet)** kaydetmesini sağlar. Resimler ise **ImgBB API** kullanılarak buluta yüklenir ve linkleri tabloya eklenir.

![Flutter](https://img.shields.io/badge/Flutter-%2302569B.svg?style=for-the-badge&logo=Flutter&logoColor=white)
![Google Sheets](https://img.shields.io/badge/Google%20Sheets-34A853?style=for-the-badge&logo=google-sheets&logoColor=white)

## ✨ Özellikler

*   📝 **Kolay Veri Girişi:** Modern ve kullanıcı dostu form arayüzü.
*   📸 **Resim Yükleme:** Galeriden fotoğraf seçip ImgBB'ye yükleme desteği.
*   ☁️ **Google Sheets Entegrasyonu:** Veriler anında bulut tablosuna işlenir.
*   🔐 **Güvenli Yapı:** API anahtarları `.env` dosyası ile koddan izole edilmiştir.
*   📱 **Responsive Tasarım:** Temiz ve anlaşılır UI.

## 🚀 Kurulum ve Yapılandırma

Bu proje güvenlik nedeniyle API anahtarlarını barındırmaz. Projeyi çalıştırmak için kendi API anahtarlarınızı oluşturmalısınız.

### 1. Projeyi Klonlayın
```bash
git clone https://github.com/KULLANICI_ADINIZ/get_sheet_api_app.git
cd get_sheet_api_app
flutter pub get
```

### 2. Google Cloud & Sheets API Ayarları
1.  [Google Cloud Console](https://console.cloud.google.com/)'a gidin ve yeni bir proje oluşturun.
2.  **Google Sheets API**'yi etkinleştirin.
3.  **Service Account** (Servis Hesabı) oluşturun ve JSON anahtarını indirin.
4.  İndirdiğiniz JSON dosyasının adını `credentials.json` yapın ve projenin `assets/` klasörüne yapıştırın.
5.  Oluşturduğunuz (veya mevcut) Google Sheet'in paylaşım ayarlarından, Service Account'un e-mail adresine **Editör** yetkisi verin.

### 3. Environment Variables (.env)
Proje ana dizinindeki `.env.example` dosyasının adını `.env` olarak değiştirin ve içini doldurun:

```ini
# Google E-Tablo ID'niz (Linkteki /d/ ile /edit arasındaki kod)
SPREADSHEET_ID=1LfmUv1GhpdH04xxxxxxxxxxxx

# Tablo içindeki sayfa adı
SHEET_NAME=Sayfa1

# ImgBB API Key (https://api.imgbb.com/)
IMGBB_API_KEY=5589acf852b02cdxxxxxxxxxxxx

# İndirdiğiniz JSON dosyasının yolu
CREDENTIALS_FILE=assets/credentials.json
```

### 4. Çalıştırın
```bash
flutter run
```

## 📂 Proje Yapısı

Kod tabanı **Clean Code** prensiplerine uygun olarak organize edilmiştir:

```text
lib/
├── services/           # ⚙️ İş mantığı (Google Sheets & ImgBB servisleri)
├── screens/            # 📱 UI Ekranları (Form & Liste)
└── main.dart           # 🚀 Giriş noktası ve Tema ayarları
```

---
*Güle güle kullanın! 🎈*

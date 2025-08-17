# HEMAT LISTRIK - Aplikasi Monitoring Energi Berbasis AI

<div align="center">
  <img src="assets/Logo-Techno-Art-2025.png" alt="TechnoArt Logo" width="240" height="140" />
  
  *Aplikasi pintar untuk mengoptimalkan konsumsi energi listrik rumah tangga dengan bantuan teknologi AI*
</div>

---

## 📋 ABSTRAK

**Hemat Listrik** adalah aplikasi mobile berbasis Flutter yang dirancang khusus untuk membantu pengguna memantau, menganalisis, dan mengoptimalkan konsumsi energi listrik rumah tangga. Aplikasi ini mengintegrasikan teknologi AI (Artificial Intelligence) melalui Google Generative AI (Gemini) untuk memberikan rekomendasi hemat energi yang personal dan akurat berdasarkan pola penggunaan perangkat elektronik pengguna.

Dengan interface yang modern dan intuitif, aplikasi ini menyediakan analisis komprehensif terhadap konsumsi listrik harian, prediksi biaya bulanan, serta tips praktis untuk mengurangi pemborosan energi. Seluruh fitur dirancang dengan pendekatan clean architecture untuk memastikan maintainability dan scalability yang optimal.

---

## 🎯 FITUR UTAMA

### 1. **Manajemen Perangkat Elektronik**

- ✅ Input data perangkat (jumlah, daya watt, jam penggunaan)
- ✅ Kategori perangkat otomatis dengan ikon yang sesuai
- ✅ Validasi input real-time dengan feedback visual
- ✅ Kalkulasi konsumsi energi per perangkat

### 2. **Analisis Konsumsi & Biaya**

- 📊 Grafik batang konsumsi harian per perangkat
- 🥧 Diagram lingkaran distribusi penggunaan energi
- 💰 Kalkulasi biaya listrik dengan tarif yang dapat disesuaikan
- 📈 Prediksi biaya bulanan berdasarkan pola penggunaan

### 3. **Rekomendasi AI yang Cerdas**

- 🤖 Integrasi Google Generative AI (Gemini 1.5 Flash)
- 💡 Tips hemat energi yang dipersonalisasi
- 🎯 Rekomendasi berbasis data real penggunaan
- 🔄 Update otomatis setiap perubahan data

### 4. **Antarmuka Modern**

- 🌙 Dark/Light mode mengikuti sistem
- 📱 Desain responsif untuk berbagai ukuran layar
- ✨ Animasi smooth dan micro-interactions
- 🎨 Material Design 3 dengan color scheme adaptif

---

## 🚀 CARA PENGGUNAAN APLIKASI

### **Langkah 1: Setup Awal**

1. **Buka aplikasi** Hemat Listrik
2. **Atur tarif listrik** sesuai dengan tarif PLN di daerah Anda (default: Rp 1.500/kWh)
3. **Siapkan data perangkat** elektronik yang akan dimonitoring

### **Langkah 2: Input Data Perangkat**

1. **Tekan tombol "+" atau "Tambah Perangkat"**
2. **Isi informasi perangkat:**
   - **Nama perangkat** (contoh: "AC Kamar Tidur", "Lampu LED Ruang Tamu")
   - **Jumlah unit** yang digunakan
   - **Daya listrik** dalam watt (cek spesifikasi perangkat)
   - **Jam penggunaan** per hari (estimasi rata-rata)
3. **Simpan data** - sistem akan otomatis menghitung konsumsi

### **Langkah 3: Analisis & Monitoring**

1. **Lihat Ringkasan Efisiensi** untuk overview cepat:

   - Total konsumsi harian (kWh)
   - Estimasi biaya harian
   - Proyeksi biaya bulanan
   - Tingkat efisiensi energi

2. **Analisis Grafik Konsumsi:**
   - **Grafik Batang**: Konsumsi per perangkat (kWh/hari)
   - **Diagram Lingkaran**: Persentase penggunaan energi
   - **Tooltip interaktif** untuk detail data

### **Langkah 4: Mendapatkan Rekomendasi AI**

1. **Otomatis**: AI akan memberikan rekomendasi setelah input data
2. **Manual**: Tekan "Refresh" untuk update rekomendasi terbaru
3. **Baca tips AI** yang disesuaikan dengan pola penggunaan Anda
4. **Implementasikan saran** untuk mengoptimalkan efisiensi energi

### **Langkah 5: Optimasi Berkelanjutan**

1. **Update data** secara berkala sesuai perubahan penggunaan
2. **Monitor tren** konsumsi melalui grafik
3. **Terapkan rekomendasi AI** secara bertahap
4. **Evaluasi hasil** melalui perbandingan data historis

---

## 🤖 PERAN ARTIFICIAL INTELLIGENCE (AI)

### **Teknologi AI yang Digunakan**

Aplikasi ini menggunakan **Google Generative AI (Gemini 1.5 Flash)**, model bahasa besar (LLM) terdepan yang mampu memahami konteks dan memberikan rekomendasi yang relevan berdasarkan data input pengguna.

### **Cara Kerja AI dalam Aplikasi**

#### 1. **Analisis Pola Konsumsi**

```
Input Data Pengguna → Analisis AI → Rekomendasi Personal
```

- AI menganalisis data konsumsi setiap perangkat
- Memahami pola penggunaan dan kebiasaan pengguna
- Mengidentifikasi peluang penghematan energi

#### 2. **Generasi Rekomendasi Cerdas**

- **Contextual Recommendations**: Tips yang disesuaikan dengan perangkat spesifik
- **Behavioral Analysis**: Saran berdasarkan jam penggunaan dan frekuensi
- **Cost-Benefit Analysis**: Prioritas penghematan dengan dampak terbesar

#### 3. **Personalisasi Tingkat Lanjut**

- **Adaptive Learning**: AI belajar dari perubahan pola penggunaan
- **Regional Optimization**: Rekomendasi disesuaikan dengan kondisi Indonesia
- **Practical Implementation**: Tips yang mudah diterapkan dalam kehidupan sehari-hari

### **Contoh Output AI yang Diberikan**

```
🔹 "Pertimbangkan mengganti lampu biasa dengan LED untuk menghemat hingga 80% energi"
🔹 "Atur AC pada suhu 25°C untuk efisiensi optimal tanpa mengurangi kenyamanan"
🔹 "Gunakan timer untuk perangkat yang tidak perlu menyala sepanjang hari"
🔹 "Lepas charger dari stop kontak saat tidak digunakan untuk menghindari phantom load"
```

### **Keamanan & Privacy AI**

- ✅ **Data Lokal**: Analisis dilakukan dengan data yang tidak menyimpan informasi personal
- ✅ **Enkripsi**: Komunikasi dengan API AI menggunakan HTTPS
- ✅ **No Personal Data**: Hanya data konsumsi energi yang diproses
- ✅ **Real-time Processing**: Rekomendasi dihasilkan secara real-time

---

## 🏗️ ARSITEKTUR TEKNIS

### **Clean Architecture Implementation**

```
lib/
├── config/          # Konfigurasi aplikasi dan konstanta
├── models/          # Data models dan struktur data
├── pages/           # Halaman utama aplikasi
├── services/        # Business logic dan API integration
├── utils/           # Helper functions dan utilities
└── widgets/         # Reusable UI components
```

### **Teknologi Stack**

- **Frontend**: Flutter (Dart) dengan Material Design 3
- **AI Integration**: Google Generative AI (Gemini 1.5 Flash)
- **Charts**: FL Chart untuk visualisasi data interaktif
- **State Management**: StatefulWidget dengan optimasi debouncing
- **Architecture**: Clean Architecture dengan separation of concerns

### **Dependencies Utama**

```yaml
dependencies:
  flutter: ^3.x.x
  google_generative_ai: ^0.x.x
  fl_chart: ^0.x.x
  intl: ^0.x.x
```

---

## 📱 KOMPATIBILITAS PLATFORM

### **Platform Support**

- ✅ **Android** (API Level 21+)

### **System Requirements**

- **RAM**: Minimum 2GB, Recommended 4GB+
- **Storage**: 50MB ruang kosong
- **Internet**: Koneksi untuk AI recommendations
- **Permissions**: Internet access untuk API calls

---

## 🎓 KESIMPULAN

**Hemat Listrik** merepresentasikan evolusi aplikasi monitoring energi dengan mengintegrasikan kekuatan Artificial Intelligence untuk memberikan solusi hemat energi yang personal dan actionable. Aplikasi ini tidak hanya menyediakan data konsumsi, tetapi juga guidance cerdas untuk optimasi penggunaan energi rumah tangga.

### **Nilai Tambah Utama:**

1. **🎯 Personal AI Recommendations**

   - Rekomendasi yang disesuaikan dengan pola penggunaan individu
   - Tips praktis yang mudah diimplementasikan
   - Continuous learning dari perubahan behavior pengguna

2. **📊 Comprehensive Energy Analytics**

   - Visualisasi data yang intuitif dan interaktif
   - Real-time calculation dengan feedback instant
   - Predictive analysis untuk planning energi jangka panjang

3. **🛠️ Technical Excellence**

   - Clean architecture untuk maintainability optimal
   - Modern UI/UX dengan responsiveness tinggi
   - Cross-platform compatibility untuk accessibility maksimal

4. **💡 Practical Impact**
   - Potential saving hingga 20-30% biaya listrik bulanan
   - Environmental awareness melalui carbon footprint reduction
   - Financial literacy dalam manajemen energi rumah tangga

### **Roadmap Pengembangan:**

- 🔮 **Machine Learning Integration** untuk predictive maintenance
- 📈 **Historical Analytics** dengan trend analysis
- 🏠 **IoT Integration** untuk monitoring real-time otomatis
- 🌐 **Community Features** untuk sharing tips antar pengguna

---

<div align="center">

### 💚 MARI BERSAMA HEMAT ENERGI, HEMAT BIAYA, SELAMATKAN BUMI

**Developed by TechnoArt Participant 2025**

</div>

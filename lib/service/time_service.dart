class TimeService {
  String getCurrentTime() {
    DateTime now = DateTime.now();
    return "Sekarang menunjukkan pukul ${now.hour} lewat ${now.minute} menit.";
  }

  String getCurrentDate({String userInput = ""}) {
    DateTime now = DateTime.now();
    List<String> namaHari = [
      "",
      "Senin",
      "Selasa",
      "Rabu",
      "Kamis",
      "Jumat",
      "Sabtu",
      "Minggu",
    ];
    List<String> namaBulan = [
      "",
      "Januari",
      "Februari",
      "Maret",
      "April",
      "Mei",
      "Juni",
      "Juli",
      "Agustus",
      "September",
      "Oktober",
      "November",
      "Desember",
    ];

    String hariIni = namaHari[now.weekday];
    String kalimatDasar =
        "hari ini adalah hari $hariIni, tanggal ${now.day} ${namaBulan[now.month]} ${now.year}.";

    String text = userInput
        .toLowerCase()
        .replaceAll('?', '')
        .replaceAll(',', '')
        .replaceAll('.', '')
        .replaceAll("'", '');

    bool pertanyaanTerbuka =
        text.contains("berapa") ||
        text.contains("hari apa") ||
        text.contains("bulan apa") ||
        text.contains("tahun apa") ||
        text.contains("atau");

    if (!pertanyaanTerbuka && text.isNotEmpty) {
      List<String> kataList = text.split(' ');
      bool adaTebakan = false;
      bool semuaCocok = true;

      for (int i = 1; i < namaHari.length; i++) {
        if (kataList.contains(namaHari[i].toLowerCase())) {
          adaTebakan = true;
          if (now.weekday != i) semuaCocok = false;
        }
      }

      for (int i = 1; i < namaBulan.length; i++) {
        if (kataList.contains(namaBulan[i].toLowerCase())) {
          adaTebakan = true;
          if (now.month != i) semuaCocok = false;
        }
      }

      for (String kata in kataList) {
        int? angka = int.tryParse(kata);
        if (angka != null) {
          if (angka >= 1900 && angka <= 2100) {
            adaTebakan = true;
            if (now.year != angka) semuaCocok = false;
          } else if (angka >= 1 && angka <= 31) {
            adaTebakan = true;
            if (now.day != angka) semuaCocok = false;
          }
        }
      }

      if (adaTebakan) {
        return semuaCocok ? "Ya, $kalimatDasar" : "Tidak, $kalimatDasar";
      }
    }

    return "Hari ini adalah hari $hariIni, tanggal ${now.day} ${namaBulan[now.month]} ${now.year}.";
  }
}

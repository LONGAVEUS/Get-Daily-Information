class TimeService {
  String getCurrentTime() {
    final DateTime now = DateTime.now();

    int jam12 = now.hour % 12;
    if (jam12 == 0) {
      jam12 = 12;
    }

    final String menit = now.minute.toString().padLeft(2, '0');
    final String keteranganWaktu = _getKeteranganWaktu(now.hour);

    return "Sekarang jam $jam12.$menit $keteranganWaktu.";
  }

  String _getKeteranganWaktu(int hour) {
    if (hour >= 4 && hour <= 10) {
      return "pagi";
    } else if (hour >= 11 && hour <= 14) {
      return "siang";
    } else if (hour >= 15 && hour <= 17) {
      return "sore";
    } else if (hour >= 18 && hour <= 23) {
      return "malam";
    } else {
      return "dini hari";
    }
  }

  String getCurrentDate({String userInput = ""}) {
    final DateTime now = DateTime.now();
    const List<String> namaHari = [
      "",
      "Senin",
      "Selasa",
      "Rabu",
      "Kamis",
      "Jumat",
      "Sabtu",
      "Minggu",
    ];
    const List<String> namaBulan = [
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

    final String hariIni = namaHari[now.weekday];
    final String bulanIni = namaBulan[now.month];

    final String lengkapKecil =
        "hari ini adalah hari $hariIni, tanggal ${now.day} $bulanIni ${now.year}.";
    final String lengkapBesar =
        "Hari ini adalah hari $hariIni, tanggal ${now.day} $bulanIni ${now.year}.";
    final String tanggalSaja =
        "hari ini tanggal ${now.day} $bulanIni ${now.year}.";
    final String bulanSaja = "sekarang bulan $bulanIni.";
    final String tahunSaja = "sekarang tahun ${now.year}.";

    final String cleaned = userInput
        .toLowerCase()
        .replaceAll('?', ' ')
        .replaceAll(',', ' ')
        .replaceAll('.', ' ')
        .replaceAll("'", '');

    final List<String> kataList = cleaned
        .split(' ')
        .where((kata) => kata.isNotEmpty)
        .toList();
    final String text = kataList.join(' ');

    final bool pertanyaanTerbuka =
        text.contains("berapa") ||
        text.contains("hari apa") ||
        text.contains("bulan apa") ||
        text.contains("tahun apa") ||
        text.contains("atau");

    bool adaTebakanHari = false;
    bool adaTebakanTanggal = false;
    bool adaTebakanBulan = false;
    bool adaTebakanTahun = false;
    bool semuaCocok = true;

    for (int i = 1; i < namaHari.length; i++) {
      if (kataList.contains(namaHari[i].toLowerCase())) {
        adaTebakanHari = true;
        if (now.weekday != i) semuaCocok = false;
      }
    }

    for (int i = 1; i < namaBulan.length; i++) {
      if (kataList.contains(namaBulan[i].toLowerCase())) {
        adaTebakanBulan = true;
        if (now.month != i) semuaCocok = false;
      }
    }

    for (final String kata in kataList) {
      final int? angka = int.tryParse(kata);
      if (angka != null) {
        if (angka >= 1900 && angka <= 2100) {
          adaTebakanTahun = true;
          if (now.year != angka) semuaCocok = false;
        } else if (angka >= 1 && angka <= 31) {
          adaTebakanTanggal = true;
          if (now.day != angka) semuaCocok = false;
        }
      }
    }

    final bool adaTebakan =
        adaTebakanHari ||
        adaTebakanTanggal ||
        adaTebakanBulan ||
        adaTebakanTahun;

    if (!pertanyaanTerbuka && adaTebakan) {
      // Tebakan Hari
      if (adaTebakanHari) {
        final bool hanyaTebakHari =
            !adaTebakanTanggal && !adaTebakanBulan && !adaTebakanTahun;

        if (semuaCocok) {
          return "Ya, $lengkapKecil";
        }
        return hanyaTebakHari
            ? "Tidak, hari ini hari $hariIni."
            : "Tidak, $lengkapKecil";
      }

      // Tebakan Tanggal
      if (adaTebakanTanggal || kataList.contains("tanggal")) {
        return semuaCocok ? "Ya, $tanggalSaja" : "Tidak, $tanggalSaja";
      }

      // Tebakan Bulan
      if (adaTebakanBulan) {
        if (adaTebakanTahun) {
          return semuaCocok
              ? "Ya, sekarang bulan $bulanIni ${now.year}."
              : "Tidak, sekarang bulan $bulanIni ${now.year}.";
        }
        return semuaCocok ? "Ya, $bulanSaja" : "Tidak, $bulanSaja";
      }

      // Tebakan Tahun
      if (adaTebakanTahun) {
        return semuaCocok ? "Ya, $tahunSaja" : "Tidak, $tahunSaja";
      }
    }

    // Pertanyaan apa / berapa / atau
    final bool tanyaHari =
        text.contains("hari apa") ||
        text.contains("sebutkan hari") ||
        adaTebakanHari;

    if (tanyaHari) {
      return lengkapBesar;
    }

    if (kataList.contains("tanggal") || adaTebakanTanggal) {
      return "Hari ini tanggal ${now.day} $bulanIni ${now.year}.";
    }

    if (kataList.contains("bulan") || adaTebakanBulan) {
      return "Sekarang bulan $bulanIni.";
    }

    if (kataList.contains("tahun") || adaTebakanTahun) {
      return "Sekarang tahun ${now.year}.";
    }

    return lengkapBesar;
  }
}

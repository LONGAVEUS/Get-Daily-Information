class TimeService {
  String getCurrentTime({String userInput = ""}) {
    final DateTime now = DateTime.now();

    int jam12 = now.hour % 12;
    if (jam12 == 0) {
      jam12 = 12;
    }

    final String menit = now.minute.toString().padLeft(2, '0');
    final String keteranganWaktu = _getKeteranganWaktu(now.hour);
    final String kalimatDasar = "sekarang jam $jam12.$menit $keteranganWaktu.";

    final String cleaned = userInput
        .toLowerCase()
        .replaceAll(':', '.')
        .replaceAll('?', ' ')
        .replaceAll(',', ' ')
        .replaceAll("'", '');

    final List<String> rawWords = cleaned
        .split(' ')
        .map((kata) {
          String w = kata.trim();
          while (w.endsWith('.')) {
            w = w.substring(0, w.length - 1);
          }
          return w;
        })
        .where((kata) => kata.isNotEmpty)
        .toList();

    final List<String> kataList = _ubahKataKeAngka(rawWords);
    final String text = kataList.join(' ');

    final bool pertanyaanTerbuka =
        kataList.contains("berapa") ||
        kataList.contains("atau") ||
        kataList.contains("tunjukkan") ||
        kataList.contains("sebutkan");

    if (!pertanyaanTerbuka && kataList.isNotEmpty) {
      int startIndex = 0;
      for (int i = 0; i < kataList.length; i++) {
        if (kataList[i] == 'jam' || kataList[i] == 'pukul') {
          startIndex = i + 1;
          break;
        }
      }

      int? tebakanJam;
      int? tebakanMenit;
      String tebakanKeterangan = "";

      if (text.contains("dini hari")) {
        tebakanKeterangan = "dini hari";
      } else if (kataList.contains("pagi")) {
        tebakanKeterangan = "pagi";
      } else if (kataList.contains("siang")) {
        tebakanKeterangan = "siang";
      } else if (kataList.contains("sore")) {
        tebakanKeterangan = "sore";
      } else if (kataList.contains("malam")) {
        tebakanKeterangan = "malam";
      }

      for (int i = startIndex; i < kataList.length; i++) {
        final String kata = kataList[i];

        if (kata == 'tanggal' ||
            kata == 'hari' ||
            kata == 'bulan' ||
            kata == 'tahun') {
          break;
        }

        if (tebakanJam == null && kata.contains('.')) {
          final List<String> parts = kata.split('.');
          if (parts.length == 2) {
            final int? jam = int.tryParse(parts[0]);
            final int? menitTebak = int.tryParse(parts[1]);
            if (jam != null &&
                menitTebak != null &&
                jam >= 0 &&
                jam <= 23 &&
                menitTebak >= 0 &&
                menitTebak <= 59) {
              tebakanJam = jam;
              tebakanMenit = menitTebak;
              continue;
            }
          }
        }

        if (tebakanJam == null &&
            kata == 'setengah' &&
            i + 1 < kataList.length) {
          final int? angka = int.tryParse(kataList[i + 1]);
          if (angka != null && angka >= 1 && angka <= 12) {
            tebakanJam = (angka == 1) ? 12 : (angka - 1);
            tebakanMenit = 30;
            i++;
            continue;
          }
        }

        final int? angka = int.tryParse(kata);
        if (angka != null) {
          if (tebakanJam == null && angka >= 0 && angka <= 23) {
            tebakanJam = angka;
          } else if (tebakanJam != null &&
              tebakanMenit == null &&
              angka >= 0 &&
              angka <= 59) {
            tebakanMenit = angka;
          }
        }
      }

      if (tebakanJam != null &&
          tebakanMenit == null &&
          (kataList.contains('tepat') || kataList.contains('pas'))) {
        tebakanMenit = 0;
      }

      if (tebakanJam != null) {
        final bool jamCocok = (tebakanJam == 0 || tebakanJam >= 13)
            ? (tebakanJam == now.hour)
            : (tebakanJam == jam12);

        final bool menitCocok =
            (tebakanMenit == null) || (tebakanMenit == now.minute);

        final bool keteranganCocok =
            tebakanKeterangan.isEmpty || (tebakanKeterangan == keteranganWaktu);

        final bool semuaCocok = jamCocok && menitCocok && keteranganCocok;

        return semuaCocok ? "Ya, $kalimatDasar" : "Tidak, $kalimatDasar";
      }
    }

    return "Sekarang jam $jam12.$menit $keteranganWaktu.";
  }

  List<String> _ubahKataKeAngka(List<String> words) {
    const Map<String, int> satuan = {
      'nol': 0,
      'kosong': 0,
      'satu': 1,
      'dua': 2,
      'tiga': 3,
      'empat': 4,
      'lima': 5,
      'enam': 6,
      'tujuh': 7,
      'delapan': 8,
      'sembilan': 9,
      'sepuluh': 10,
      'sebelas': 11,
      'seperempat': 15,
    };

    final List<String> hasil = [];
    int i = 0;

    while (i < words.length) {
      final String kata = words[i];

      if (satuan.containsKey(kata)) {
        final int nilai = satuan[kata]!;

        // Contoh: "tujuh belas" -> "17"
        if (nilai >= 2 &&
            nilai <= 9 &&
            i + 1 < words.length &&
            words[i + 1] == 'belas') {
          hasil.add((nilai + 10).toString());
          i += 2;
          continue;
        }

        if (nilai >= 2 &&
            nilai <= 5 &&
            i + 1 < words.length &&
            words[i + 1] == 'puluh') {
          int puluhan = nilai * 10;
          if (i + 2 < words.length &&
              satuan.containsKey(words[i + 2]) &&
              satuan[words[i + 2]]! >= 1 &&
              satuan[words[i + 2]]! <= 9) {
            puluhan += satuan[words[i + 2]]!;
            hasil.add(puluhan.toString());
            i += 3;
          } else {
            hasil.add(puluhan.toString());
            i += 2;
          }
          continue;
        }

        hasil.add(nilai.toString());
        i++;
      } else {
        hasil.add(kata);
        i++;
      }
    }

    return hasil;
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

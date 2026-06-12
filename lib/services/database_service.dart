import '../models/laporan.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  DatabaseService._init();

  static final List<Laporan> _laporan = [
    Laporan(
      id: 1,
      nomorLaporan: 'LP/2026/06/0001',
      judul: 'Pencurian Sepeda Motor',
      deskripsi: 'Korban kehilangan sepeda motor Honda Beat warna merah di parkiran pasar.',
      lokasi: 'Pasar Tradisional Jl. Merdeka No. 12',
      tanggalKejadian: '05-06-2026',
      tanggalLapor: '06-06-2026',
      jenisTindakPidana: 'Pencurian',
      pelaporNama: 'Siti Rahayu',
      pelaporPhone: '081234567890',
      status: 'Diproses',
      petugasId: 1,
      createdAt: '2026-06-06T08:00:00',
    ),
    Laporan(
      id: 2,
      nomorLaporan: 'LP/2026/06/0002',
      judul: 'Penipuan Online Belanja',
      deskripsi: 'Korban tertipu belanja online, uang sudah ditransfer namun barang tidak dikirim.',
      lokasi: 'Jl. Sudirman No. 45, Kec. Tengah',
      tanggalKejadian: '07-06-2026',
      tanggalLapor: '07-06-2026',
      jenisTindakPidana: 'Penipuan',
      pelaporNama: 'Budi Prakoso',
      pelaporPhone: '082345678901',
      status: 'Menunggu',
      petugasId: 1,
      createdAt: '2026-06-07T10:30:00',
    ),
    Laporan(
      id: 3,
      nomorLaporan: 'LP/2026/06/0003',
      judul: 'Penganiayaan di Warung',
      deskripsi: 'Terjadi perkelahian antar warga di warung makan, satu orang mengalami luka ringan.',
      lokasi: 'Warung Makan Bu Sari, Jl. Kaliurang Km 5',
      tanggalKejadian: '03-06-2026',
      tanggalLapor: '03-06-2026',
      jenisTindakPidana: 'Penganiayaan',
      pelaporNama: 'Agus Wibowo',
      pelaporPhone: '083456789012',
      status: 'Selesai',
      petugasId: 2,
      createdAt: '2026-06-03T14:00:00',
    ),
    Laporan(
      id: 4,
      nomorLaporan: 'LP/2026/06/0004',
      judul: 'Penemuan Narkoba',
      deskripsi: 'Ditemukan paket mencurigakan berisi narkoba jenis sabu di dalam tas tersangka.',
      lokasi: 'Terminal Bus Jl. Raya Utama',
      tanggalKejadian: '08-06-2026',
      tanggalLapor: '08-06-2026',
      jenisTindakPidana: 'Narkoba',
      pelaporNama: 'Petugas Patroli',
      pelaporPhone: '110',
      status: 'Diproses',
      petugasId: 2,
      createdAt: '2026-06-08T09:15:00',
    ),
    Laporan(
      id: 5,
      nomorLaporan: 'LP/2026/06/0005',
      judul: 'Kecelakaan Lalu Lintas',
      deskripsi: 'Tabrakan antara dua sepeda motor di persimpangan jalan, dua korban luka-luka.',
      lokasi: 'Persimpangan Jl. Ahmad Yani - Jl. Diponegoro',
      tanggalKejadian: '09-06-2026',
      tanggalLapor: '09-06-2026',
      jenisTindakPidana: 'Kecelakaan Lalu Lintas',
      pelaporNama: 'Rizky Ramadhan',
      pelaporPhone: '085678901234',
      status: 'Menunggu',
      petugasId: 1,
      createdAt: '2026-06-09T07:45:00',
    ),
  ];

  static int _nextId = 6;

  Future<List<Laporan>> getAllLaporan() async {
    return List.from(_laporan.reversed);
  }

  Future<int> insertLaporan(Laporan laporan) async {
    final newLaporan = Laporan(
      id: _nextId,
      nomorLaporan: laporan.nomorLaporan,
      judul: laporan.judul,
      deskripsi: laporan.deskripsi,
      lokasi: laporan.lokasi,
      tanggalKejadian: laporan.tanggalKejadian,
      tanggalLapor: laporan.tanggalLapor,
      jenisTindakPidana: laporan.jenisTindakPidana,
      pelaporNama: laporan.pelaporNama,
      pelaporPhone: laporan.pelaporPhone,
      status: laporan.status,
      petugasId: laporan.petugasId,
      createdAt: laporan.createdAt,
    );
    _laporan.add(newLaporan);
    return _nextId++;
  }

  Future<int> updateLaporan(Laporan laporan) async {
    final index = _laporan.indexWhere((l) => l.id == laporan.id);
    if (index != -1) _laporan[index] = laporan;
    return 1;
  }

  Future<int> deleteLaporan(int id) async {
    _laporan.removeWhere((l) => l.id == id);
    return 1;
  }

  Future<Map<String, int>> getLaporanStats() async {
    return {
      'total': _laporan.length,
      'menunggu': _laporan.where((l) => l.status == 'Menunggu').length,
      'diproses': _laporan.where((l) => l.status == 'Diproses').length,
      'selesai': _laporan.where((l) => l.status == 'Selesai').length,
    };
  }
}

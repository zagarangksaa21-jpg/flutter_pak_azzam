class Laporan {
  final int? id;
  final String nomorLaporan;
  final String judul;
  final String deskripsi;
  final String lokasi;
  final String tanggalKejadian;
  final String tanggalLapor;
  final String jenisTindakPidana;
  final String pelaporNama;
  final String pelaporPhone;
  final String status;
  final int? petugasId;
  final String createdAt;

  Laporan({
    this.id,
    required this.nomorLaporan,
    required this.judul,
    required this.deskripsi,
    required this.lokasi,
    required this.tanggalKejadian,
    required this.tanggalLapor,
    required this.jenisTindakPidana,
    required this.pelaporNama,
    required this.pelaporPhone,
    required this.status,
    this.petugasId,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'nomorLaporan': nomorLaporan,
      'judul': judul,
      'deskripsi': deskripsi,
      'lokasi': lokasi,
      'tanggalKejadian': tanggalKejadian,
      'tanggalLapor': tanggalLapor,
      'jenisTindakPidana': jenisTindakPidana,
      'pelaporNama': pelaporNama,
      'pelaporPhone': pelaporPhone,
      'status': status,
      'petugasId': petugasId,
      'createdAt': createdAt,
    };
  }

  factory Laporan.fromMap(Map<String, dynamic> map) {
    return Laporan(
      id: map['id'],
      nomorLaporan: map['nomorLaporan'],
      judul: map['judul'],
      deskripsi: map['deskripsi'],
      lokasi: map['lokasi'],
      tanggalKejadian: map['tanggalKejadian'],
      tanggalLapor: map['tanggalLapor'],
      jenisTindakPidana: map['jenisTindakPidana'],
      pelaporNama: map['pelaporNama'],
      pelaporPhone: map['pelaporPhone'],
      status: map['status'],
      petugasId: map['petugasId'],
      createdAt: map['createdAt'],
    );
  }

  Laporan copyWith({
    int? id,
    String? nomorLaporan,
    String? judul,
    String? deskripsi,
    String? lokasi,
    String? tanggalKejadian,
    String? tanggalLapor,
    String? jenisTindakPidana,
    String? pelaporNama,
    String? pelaporPhone,
    String? status,
    int? petugasId,
    String? createdAt,
  }) {
    return Laporan(
      id: id ?? this.id,
      nomorLaporan: nomorLaporan ?? this.nomorLaporan,
      judul: judul ?? this.judul,
      deskripsi: deskripsi ?? this.deskripsi,
      lokasi: lokasi ?? this.lokasi,
      tanggalKejadian: tanggalKejadian ?? this.tanggalKejadian,
      tanggalLapor: tanggalLapor ?? this.tanggalLapor,
      jenisTindakPidana: jenisTindakPidana ?? this.jenisTindakPidana,
      pelaporNama: pelaporNama ?? this.pelaporNama,
      pelaporPhone: pelaporPhone ?? this.pelaporPhone,
      status: status ?? this.status,
      petugasId: petugasId ?? this.petugasId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

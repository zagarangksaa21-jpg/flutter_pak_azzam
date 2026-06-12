import 'package:flutter/material.dart';
import '../../models/laporan.dart';
import '../../services/auth_service.dart';
import '../../services/database_service.dart';

class LaporanFormScreen extends StatefulWidget {
  final Laporan? laporan;

  const LaporanFormScreen({super.key, this.laporan});

  @override
  State<LaporanFormScreen> createState() => _LaporanFormScreenState();
}

class _LaporanFormScreenState extends State<LaporanFormScreen> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  late final TextEditingController _judulCtrl;
  late final TextEditingController _deskripsiCtrl;
  late final TextEditingController _lokasiCtrl;
  late final TextEditingController _tanggalKejadianCtrl;
  late final TextEditingController _pelaporNamaCtrl;
  late final TextEditingController _pelaporPhoneCtrl;

  String _selectedJenis = 'Pencurian';
  String _selectedStatus = 'Menunggu';

  final List<String> _jenisList = [
    'Pencurian',
    'Perampokan',
    'Penipuan',
    'Penganiayaan',
    'Narkoba',
    'Kecelakaan Lalu Lintas',
    'Vandalisme',
    'Lainnya',
  ];

  bool get _isEditing => widget.laporan != null;

  @override
  void initState() {
    super.initState();
    final l = widget.laporan;
    _judulCtrl = TextEditingController(text: l?.judul ?? '');
    _deskripsiCtrl = TextEditingController(text: l?.deskripsi ?? '');
    _lokasiCtrl = TextEditingController(text: l?.lokasi ?? '');
    _tanggalKejadianCtrl =
        TextEditingController(text: l?.tanggalKejadian ?? '');
    _pelaporNamaCtrl = TextEditingController(text: l?.pelaporNama ?? '');
    _pelaporPhoneCtrl = TextEditingController(text: l?.pelaporPhone ?? '');
    if (l != null) {
      _selectedJenis = l.jenisTindakPidana;
      _selectedStatus = l.status;
    }
  }

  @override
  void dispose() {
    _judulCtrl.dispose();
    _deskripsiCtrl.dispose();
    _lokasiCtrl.dispose();
    _tanggalKejadianCtrl.dispose();
    _pelaporNamaCtrl.dispose();
    _pelaporPhoneCtrl.dispose();
    super.dispose();
  }

  String _generateNomorLaporan() {
    final now = DateTime.now();
    final seq = now.millisecondsSinceEpoch.toString().substring(7);
    return 'LP/${now.year}/${now.month.toString().padLeft(2, '0')}/$seq';
  }

  Future<void> _selectDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      _tanggalKejadianCtrl.text =
          '${picked.day.toString().padLeft(2, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.year}';
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);
    try {
      final now = DateTime.now();
      final nowStr =
          '${now.day.toString().padLeft(2, '0')}-${now.month.toString().padLeft(2, '0')}-${now.year}';

      if (_isEditing) {
        final updated = widget.laporan!.copyWith(
          judul: _judulCtrl.text.trim(),
          deskripsi: _deskripsiCtrl.text.trim(),
          lokasi: _lokasiCtrl.text.trim(),
          tanggalKejadian: _tanggalKejadianCtrl.text.trim(),
          jenisTindakPidana: _selectedJenis,
          pelaporNama: _pelaporNamaCtrl.text.trim(),
          pelaporPhone: _pelaporPhoneCtrl.text.trim(),
          status: _selectedStatus,
        );
        await DatabaseService.instance.updateLaporan(updated);
        if (mounted) Navigator.pop(context, updated);
      } else {
        final laporan = Laporan(
          nomorLaporan: _generateNomorLaporan(),
          judul: _judulCtrl.text.trim(),
          deskripsi: _deskripsiCtrl.text.trim(),
          lokasi: _lokasiCtrl.text.trim(),
          tanggalKejadian: _tanggalKejadianCtrl.text.trim(),
          tanggalLapor: nowStr,
          jenisTindakPidana: _selectedJenis,
          pelaporNama: _pelaporNamaCtrl.text.trim(),
          pelaporPhone: _pelaporPhoneCtrl.text.trim(),
          status: _selectedStatus,
          petugasId: AuthService.currentUser?.id,
          createdAt: now.toIso8601String(),
        );
        await DatabaseService.instance.insertLaporan(laporan);
        if (mounted) Navigator.pop(context);
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Laporan' : 'Tambah Laporan'),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sectionLabel('Informasi Laporan'),
              DropdownButtonFormField<String>(
                initialValue: _selectedJenis,
                decoration: const InputDecoration(
                  labelText: 'Jenis Tindak Pidana',
                  prefixIcon: Icon(Icons.category),
                ),
                items: _jenisList
                    .map((j) => DropdownMenuItem(value: j, child: Text(j)))
                    .toList(),
                onChanged: (val) =>
                    setState(() => _selectedJenis = val ?? _selectedJenis),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _judulCtrl,
                decoration: const InputDecoration(
                  labelText: 'Judul / Nama Kasus',
                  prefixIcon: Icon(Icons.title),
                ),
                validator: (v) =>
                    v?.isEmpty == true ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _lokasiCtrl,
                decoration: const InputDecoration(
                  labelText: 'Lokasi Kejadian',
                  prefixIcon: Icon(Icons.location_on),
                ),
                validator: (v) =>
                    v?.isEmpty == true ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _tanggalKejadianCtrl,
                readOnly: true,
                onTap: _selectDate,
                decoration: const InputDecoration(
                  labelText: 'Tanggal Kejadian',
                  prefixIcon: Icon(Icons.calendar_today),
                  hintText: 'Tap untuk pilih tanggal',
                ),
                validator: (v) =>
                    v?.isEmpty == true ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _deskripsiCtrl,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Uraian Kejadian',
                  prefixIcon: Icon(Icons.description),
                  alignLabelWithHint: true,
                ),
                validator: (v) =>
                    v?.isEmpty == true ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 20),
              _sectionLabel('Data Pelapor'),
              TextFormField(
                controller: _pelaporNamaCtrl,
                decoration: const InputDecoration(
                  labelText: 'Nama Pelapor',
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (v) =>
                    v?.isEmpty == true ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _pelaporPhoneCtrl,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Nomor Telepon Pelapor',
                  prefixIcon: Icon(Icons.phone),
                ),
                validator: (v) =>
                    v?.isEmpty == true ? 'Wajib diisi' : null,
              ),
              if (_isEditing) ...[
                const SizedBox(height: 20),
                _sectionLabel('Status Laporan'),
                DropdownButtonFormField<String>(
                  initialValue: _selectedStatus,
                  decoration: const InputDecoration(
                    labelText: 'Status',
                    prefixIcon: Icon(Icons.info_outline),
                  ),
                  items: ['Menunggu', 'Diproses', 'Selesai']
                      .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                      .toList(),
                  onChanged: (val) =>
                      setState(() => _selectedStatus = val ?? _selectedStatus),
                ),
              ],
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _save,
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : Text(
                          _isEditing ? 'SIMPAN PERUBAHAN' : 'SIMPAN LAPORAN',
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.bold),
                        ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionLabel(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Color(0xFF003087),
        ),
      ),
    );
  }
}

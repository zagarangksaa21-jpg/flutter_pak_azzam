import 'package:flutter/material.dart';
import '../../models/laporan.dart';
import '../../services/database_service.dart';
import 'laporan_form_screen.dart';

class LaporanDetailScreen extends StatefulWidget {
  final Laporan laporan;

  const LaporanDetailScreen({super.key, required this.laporan});

  @override
  State<LaporanDetailScreen> createState() => _LaporanDetailScreenState();
}

class _LaporanDetailScreenState extends State<LaporanDetailScreen> {
  late Laporan _laporan;

  @override
  void initState() {
    super.initState();
    _laporan = widget.laporan;
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Menunggu':
        return Colors.orange;
      case 'Diproses':
        return Colors.blue;
      case 'Selesai':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  Future<void> _updateStatus(String newStatus) async {
    final updated = _laporan.copyWith(status: newStatus);
    await DatabaseService.instance.updateLaporan(updated);
    setState(() => _laporan = updated);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Status diperbarui ke "$newStatus"'),
          backgroundColor: Colors.green,
        ),
      );
    }
  }

  Future<void> _deleteLaporan() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Hapus Laporan'),
        content:
            const Text('Apakah Anda yakin ingin menghapus laporan ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Hapus'),
          ),
        ],
      ),
    );
    if (confirm == true) {
      await DatabaseService.instance.deleteLaporan(_laporan.id!);
      if (mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Laporan'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              final result = await Navigator.push<Laporan>(
                context,
                MaterialPageRoute(
                  builder: (_) => LaporanFormScreen(laporan: _laporan),
                ),
              );
              if (result != null) setState(() => _laporan = result);
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: _deleteLaporan,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    _laporan.nomorLaporan,
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: _statusColor(_laporan.status).withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: _statusColor(_laporan.status)),
                  ),
                  child: Text(
                    _laporan.status,
                    style: TextStyle(
                      color: _statusColor(_laporan.status),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              _laporan.judul,
              style: const TextStyle(
                  fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              _laporan.jenisTindakPidana,
              style: const TextStyle(
                  color: Color(0xFF003087), fontWeight: FontWeight.w500),
            ),
            const Divider(height: 32),
            _DetailSection(title: 'Informasi Kejadian', children: [
              _DetailRow('Lokasi', _laporan.lokasi, Icons.location_on),
              _DetailRow('Tanggal Kejadian', _laporan.tanggalKejadian,
                  Icons.calendar_today),
              _DetailRow('Tanggal Lapor', _laporan.tanggalLapor,
                  Icons.calendar_month),
            ]),
            const SizedBox(height: 12),
            _DetailSection(title: 'Uraian Kejadian', children: [
              Text(
                _laporan.deskripsi,
                style: const TextStyle(color: Colors.black87, height: 1.5),
              ),
            ]),
            const SizedBox(height: 12),
            _DetailSection(title: 'Data Pelapor', children: [
              _DetailRow('Nama', _laporan.pelaporNama, Icons.person),
              _DetailRow('Telepon', _laporan.pelaporPhone, Icons.phone),
            ]),
            const SizedBox(height: 24),
            const Text(
              'Perbarui Status',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 10),
            Row(
              children: ['Menunggu', 'Diproses', 'Selesai'].map((status) {
                final isSelected = _laporan.status == status;
                final color = _statusColor(status);
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: OutlinedButton(
                      onPressed: isSelected ? null : () => _updateStatus(status),
                      style: OutlinedButton.styleFrom(
                        backgroundColor: isSelected
                            ? color.withValues(alpha: 0.1)
                            : null,
                        side: BorderSide(color: color),
                      ),
                      child: Text(
                        status,
                        style: TextStyle(color: color, fontSize: 12),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}

class _DetailSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _DetailSection({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withValues(alpha: 0.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFF003087),
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 10),
          ...children,
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const _DetailRow(this.label, this.value, this.icon);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 15, color: Colors.grey),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(fontSize: 11, color: Colors.grey)),
                Text(value, style: const TextStyle(fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

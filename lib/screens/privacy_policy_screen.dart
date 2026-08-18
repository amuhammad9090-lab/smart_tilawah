import 'package:flutter/material.dart';
import '../utils/theme.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kebijakan Privasi'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: const [
          _Section(
            title: 'Data yang Kami Kumpulkan',
            body:
                'Smart Tilawah menyimpan data akun (nama, email, foto profil) dari Google Sign-In, '
                'serta progres belajar kamu (materi yang sudah diselesaikan, hasil setoran bacaan, '
                'dan riwayat murajaah) untuk keperluan menyimpan kemajuan belajar.',
          ),
          _Section(
            title: 'Rekaman Audio',
            body:
                'Saat kamu melakukan setoran bacaan atau latihan pelafalan, rekaman audio disimpan '
                'sementara di perangkat untuk keperluan koreksi. Rekaman tidak dibagikan ke pihak '
                'ketiga di luar proses koreksi bacaan.',
          ),
          _Section(
            title: 'Penggunaan Data',
            body:
                'Data yang dikumpulkan digunakan semata untuk personalisasi pengalaman belajar, '
                'menampilkan progres, dan meningkatkan kualitas fitur di dalam aplikasi.',
          ),
          _Section(
            title: 'Keamanan',
            body:
                'Data akun kamu dikelola melalui Firebase Authentication dengan standar keamanan '
                'industri. Kami tidak pernah menjual data pribadi kamu ke pihak ketiga.',
          ),
          _Section(
            title: 'Hak Kamu',
            body:
                'Kamu bisa menghapus akun beserta seluruh data belajar kapan pun lewat menu '
                'Pengaturan > Hapus Akun. Tindakan ini bersifat permanen.',
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final String body;
  const _Section({required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppTheme.text(context),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            body,
            style: TextStyle(
              fontSize: 14,
              color: AppTheme.textMuted(context),
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

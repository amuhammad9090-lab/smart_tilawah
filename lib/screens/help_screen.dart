import 'package:flutter/material.dart';
import '../utils/theme.dart';

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  static const _faqs = [
    (
      'Gimana cara mulai belajar?',
      'Buka tab Belajar, pilih salah satu Bab (Hijaiyah, Tahsin, atau Tajwid), lalu tap pelajaran yang mau dikerjain.',
    ),
    (
      'Kenapa setoran bacaan saya belum dikoreksi?',
      'Setoran dikoreksi manual oleh ustadz, biasanya butuh waktu beberapa jam sampai 1 hari kerja. Kamu bisa cek statusnya di Riwayat Setoran.',
    ),
    (
      'Bisa belajar offline?',
      'Sebagian materi teks bisa diakses offline, tapi untuk setoran bacaan dan sinkronisasi progres tetap butuh koneksi internet.',
    ),
    (
      'Gimana cara ganti akun?',
      'Buka Profil > Pengaturan > Keluar Akun, lalu login lagi pakai akun Google yang lain.',
    ),
    (
      'Data belajar saya aman gak kalau ganti HP?',
      'Aman — progres belajar tersimpan di akun kamu, bukan di perangkat. Tinggal login pakai akun Google yang sama di HP baru.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bantuan'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Pertanyaan yang Sering Diajukan',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: AppTheme.text(context),
            ),
          ),
          const SizedBox(height: 16),
          for (final faq in _faqs) _FaqTile(question: faq.$1, answer: faq.$2),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.email_outlined, color: AppTheme.primaryNavy),
              title: const Text(
                'Masih butuh bantuan?',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: const Text('Hubungi kami di support@smarttilawah.app'),
            ),
          ),
        ],
      ),
    );
  }
}

class _FaqTile extends StatelessWidget {
  final String question;
  final String answer;
  const _FaqTile({required this.question, required this.answer});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ExpansionTile(
        title: Text(
          question,
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
        ),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            answer,
            style: TextStyle(fontSize: 13, color: AppTheme.textMuted(context), height: 1.5),
          ),
        ],
      ),
    );
  }
}

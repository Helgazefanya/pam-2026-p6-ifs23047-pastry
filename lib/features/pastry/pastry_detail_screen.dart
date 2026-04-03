// lib/features/pastry/pastry_detail_screen.dart

import 'package:flutter/material.dart';
import '../../data/dummy_data.dart';
import '../../data/models/pastry_model.dart';
import '../../shared/widgets/loading_widget.dart';
import '../../shared/widgets/top_app_bar_widget.dart';

class PastryDetailScreen extends StatefulWidget {
  const PastryDetailScreen({super.key, required this.pastryName});

  final String pastryName;

  @override
  State<PastryDetailScreen> createState() => _PastryDetailScreenState();
}

class _PastryDetailScreenState extends State<PastryDetailScreen> {
  PastryModel? _pastry;

  @override
  void initState() {
    super.initState();
    // Simulasi pemuatan data
    Future.microtask(() {
      final result = DummyData.getPastryData()
          .where((p) => p.nama == widget.pastryName)
          .firstOrNull;
      if (mounted) {
        setState(() => _pastry = result);
        // Kembali jika data tidak ditemukan
        if (result == null && mounted) {
          Navigator.of(context).pop();
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_pastry == null) {
      return Scaffold(
        appBar: TopAppBarWidget(
          title: widget.pastryName,
          showBackButton: true,
        ),
        body: const LoadingWidget(),
      );
    }

    return Scaffold(
      appBar: TopAppBarWidget(
        title: _pastry!.nama,
        showBackButton: true,
      ),
      body: _PastryDetailBody(pastry: _pastry!),
    );
  }
}

class _PastryDetailBody extends StatelessWidget {
  const _PastryDetailBody({required this.pastry});

  final PastryModel pastry;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // Gambar dan nama
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image.asset(
                    pastry.gambar,
                    width: double.infinity,
                    height: 250,
                    fit: BoxFit.cover, // Diubah ke cover agar lebih menggugah selera
                    errorBuilder: (context, error, stackTrace) => Container(
                      height: 250,
                      color: colorScheme.secondaryContainer,
                      child: Icon(
                        Icons.bakery_dining,
                        size: 80,
                        color: colorScheme.secondary,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  pastry.nama,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colorScheme.primary,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          // Section Deskripsi
          _InfoCard(
            title: 'Tentang Menu',
            content: pastry.deskripsi,
            icon: Icons.info_outline,
          ),
          const SizedBox(height: 16),

          // Section Bahan Utama (Sebelumnya Manfaat)
          _InfoCard(
            title: 'Bahan Utama',
            content: pastry.bahanUtama,
            icon: Icons.egg_outlined,
          ),
          const SizedBox(height: 16),

          // Section Informasi Kalori (Sebelumnya Efek Samping)
          _InfoCard(
            title: 'Informasi Nutrisi',
            content: pastry.kalori,
            icon: Icons.restaurant,
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.title,
    required this.content,
    required this.icon,
  });

  final String title;
  final String content;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      elevation: 2,
      color: colorScheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: colorScheme.primary),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            Text(
              content,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

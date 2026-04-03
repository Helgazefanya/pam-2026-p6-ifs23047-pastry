// lib/features/pastry/pastry_screen.dart

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/constants/route_constants.dart';
import '../../data/dummy_data.dart';
import '../../data/models/pastry_model.dart';
import '../../shared/widgets/top_app_bar_widget.dart';

class PastryScreen extends StatefulWidget {
  const PastryScreen({super.key});

  @override
  State<PastryScreen> createState() => _PastryScreenState();
}

class _PastryScreenState extends State<PastryScreen> {
  // Menggunakan PastryModel dan fungsi data pastry yang baru
  List<PastryModel> _pastries = DummyData.getPastryData();
  String _searchQuery = '';

  void _onSearchQueryChange(String query) {
    setState(() {
      _searchQuery = query;
      _pastries = DummyData.getPastryData()
          .where((p) => p.nama.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: TopAppBarWidget(
        title: 'Katalog Pastry',
        withSearch: true,
        searchQuery: _searchQuery,
        onSearchQueryChange: _onSearchQueryChange,
      ),
      body: _PastryBody(
        pastries: _pastries,
        onOpen: (pastryName) {
          // Navigasi ke detail (pastikan RouteConstants sudah disesuaikan ke /pastry)
          context.go('${RouteConstants.pastry}/$pastryName');
        },
      ),
    );
  }
}

class _PastryBody extends StatelessWidget {
  const _PastryBody({required this.pastries, required this.onOpen});

  final List<PastryModel> pastries;
  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) {
    if (pastries.isEmpty) {
      return Center(
        child: Card(
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Pastry tidak ditemukan!',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: pastries.length,
      itemBuilder: (context, index) {
        return _PastryItemCard(
          pastry: pastries[index],
          onOpen: onOpen,
        );
      },
    );
  }
}

class _PastryItemCard extends StatelessWidget {
  const _PastryItemCard({required this.pastry, required this.onOpen});

  final PastryModel pastry;
  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      elevation: 4,
      color: colorScheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => onOpen(pastry.nama),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              // Gambar Pastry
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  pastry.gambar,
                  width: 80,
                  height: 80,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 80,
                    height: 80,
                    color: colorScheme.secondaryContainer,
                    child: Icon(Icons.bakery_dining, color: colorScheme.secondary),
                  ),
                ),
              ),
              const SizedBox(width: 16),

              // Nama dan Deskripsi Singkat
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      pastry.nama,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      pastry.deskripsi,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, color: colorScheme.outline),
            ],
          ),
        ),
      ),
    );
  }
}

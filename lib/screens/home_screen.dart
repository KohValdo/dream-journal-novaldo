import 'package:flutter/material.dart';
import '../models/dream.dart';
import '../services/dream_service.dart';
import '../utils/constants.dart';
import '../widgets/dream_card.dart';
import 'add_edit_dream_screen.dart';
import 'dream_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final DreamService _service = DreamService();
  late Future<List<Dream>> _futureDreams;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  void _refresh() {
    setState(() {
      _futureDreams = _service.getDreams();
    });
  }

  Future<void> _openAddScreen() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AddEditDreamScreen()),
    );
    if (result == true) _refresh();
  }

  Future<void> _openDetail(Dream dream) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DreamDetailScreen(dream: dream)),
    );
    if (result == true) _refresh();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          '🌙  Dream Journal',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 22,
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.nightGradient),
        child: RefreshIndicator(
          color: AppColors.primary,
          backgroundColor: AppColors.surface,
          onRefresh: () async => _refresh(),
          child: FutureBuilder<List<Dream>>(
            future: _futureDreams,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(
                  child: CircularProgressIndicator(color: AppColors.primary),
                );
              }
              if (snapshot.hasError) {
                return _ErrorState(
                  message: '${snapshot.error}',
                  onRetry: _refresh,
                );
              }
              final dreams = snapshot.data ?? [];
              if (dreams.isEmpty) {
                return ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  children: const [
                    SizedBox(height: 120),
                    _EmptyState(),
                  ],
                );
              }
              return ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.only(top: 8, bottom: 90),
                itemCount: dreams.length,
                itemBuilder: (context, index) {
                  final dream = dreams[index];
                  return DreamCard(
                    dream: dream,
                    onTap: () => _openDetail(dream),
                  );
                },
              );
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primary,
        onPressed: _openAddScreen,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('Catat Mimpi', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text('✨🌙✨', style: TextStyle(fontSize: 40)),
        const SizedBox(height: 16),
        const Text(
          'Belum ada mimpi tercatat',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 6),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 40),
          child: Text(
            'Ketuk tombol "Catat Mimpi" untuk mulai menulis mimpi pertamamu.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
        ),
      ],
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorState({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        const SizedBox(height: 120),
        const Icon(Icons.cloud_off, color: AppColors.danger, size: 40),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Text(
            'Gagal memuat data:\n$message',
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.textSecondary),
          ),
        ),
        const SizedBox(height: 12),
        Center(
          child: TextButton(
            onPressed: onRetry,
            child: const Text('Coba Lagi',
                style: TextStyle(color: AppColors.primaryLight)),
          ),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/dream.dart';
import '../services/dream_service.dart';
import '../utils/constants.dart';
import '../widgets/mood_selector.dart';

class AddEditDreamScreen extends StatefulWidget {
  final Dream? existingDream;

  const AddEditDreamScreen({super.key, this.existingDream});

  @override
  State<AddEditDreamScreen> createState() => _AddEditDreamScreenState();
}

class _AddEditDreamScreenState extends State<AddEditDreamScreen> {
  final _formKey = GlobalKey<FormState>();
  final _service = DreamService();

  late final TextEditingController _titleCtrl;
  late final TextEditingController _descCtrl;
  late final TextEditingController _tagsCtrl;
  late DateTime _dreamDate;
  late String _mood;
  late bool _isLucid;
  bool _saving = false;

  bool get _isEditing => widget.existingDream != null;

  @override
  void initState() {
    super.initState();
    final d = widget.existingDream;
    _titleCtrl = TextEditingController(text: d?.title ?? '');
    _descCtrl = TextEditingController(text: d?.description ?? '');
    _tagsCtrl = TextEditingController(text: d?.tags.join(', ') ?? '');
    _dreamDate = d?.dreamDate ?? DateTime.now();
    _mood = d?.mood ?? dreamMoods.keys.first;
    _isLucid = d?.isLucid ?? false;
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _tagsCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _dreamDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      builder: (context, child) => Theme(
        data: ThemeData.dark().copyWith(
          colorScheme: const ColorScheme.dark(
            primary: AppColors.primary,
            surface: AppColors.surface,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _dreamDate = picked);
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _saving = true);

    final tags = _tagsCtrl.text
        .split(',')
        .map((t) => t.trim())
        .where((t) => t.isNotEmpty)
        .toList();

    final dream = Dream(
      id: widget.existingDream?.id,
      title: _titleCtrl.text.trim(),
      description: _descCtrl.text.trim(),
      mood: _mood,
      dreamDate: _dreamDate,
      isLucid: _isLucid,
      tags: tags,
    );

    try {
      if (_isEditing) {
        await _service.updateDream(dream);
      } else {
        await _service.addDream(dream);
      }
      if (mounted) Navigator.pop(context, true);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Gagal menyimpan: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          _isEditing ? 'Edit Mimpi' : 'Catat Mimpi Baru',
          style: const TextStyle(color: AppColors.textPrimary),
        ),
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
      ),
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.nightGradient),
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              _label('Judul Mimpi'),
              TextFormField(
                controller: _titleCtrl,
                style: const TextStyle(color: AppColors.textPrimary),
                decoration: _inputDecoration('Contoh: Terbang di atas kota'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Judul wajib diisi' : null,
              ),
              const SizedBox(height: 18),

              _label('Cerita Mimpi'),
              TextFormField(
                controller: _descCtrl,
                maxLines: 5,
                style: const TextStyle(color: AppColors.textPrimary),
                decoration: _inputDecoration('Ceritakan mimpimu selengkap mungkin...'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Cerita wajib diisi' : null,
              ),
              const SizedBox(height: 18),

              _label('Tanggal Mimpi'),
              InkWell(
                onTap: _pickDate,
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceLight,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.calendar_today,
                          size: 18, color: AppColors.primaryLight),
                      const SizedBox(width: 10),
                      Text(
                        DateFormat('EEEE, d MMMM yyyy').format(_dreamDate),
                        style: const TextStyle(color: AppColors.textPrimary),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),

              _label('Suasana Mimpi'),
              MoodSelector(
                selectedMood: _mood,
                onChanged: (m) => setState(() => _mood = m),
              ),
              const SizedBox(height: 18),

              _label('Tag (pisahkan dengan koma)'),
              TextFormField(
                controller: _tagsCtrl,
                style: const TextStyle(color: AppColors.textPrimary),
                decoration: _inputDecoration('terbang, kilas balik, keluarga'),
              ),
              const SizedBox(height: 10),

              SwitchListTile(
                value: _isLucid,
                onChanged: (v) => setState(() => _isLucid = v),
                activeColor: AppColors.accentGold,
                contentPadding: EdgeInsets.zero,
                title: const Text(
                  'Ini mimpi lucid (sadar sedang bermimpi)',
                  style: TextStyle(color: AppColors.textPrimary, fontSize: 14),
                ),
              ),
              const SizedBox(height: 24),

              SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: _saving ? null : _save,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: _saving
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                              color: Colors.white, strokeWidth: 2),
                        )
                      : Text(
                          _isEditing ? 'Simpan Perubahan' : 'Simpan Mimpi',
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w600),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          text,
          style: const TextStyle(
            color: AppColors.textSecondary,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      );

  InputDecoration _inputDecoration(String hint) => InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: AppColors.textSecondary),
        filled: true,
        fillColor: AppColors.surfaceLight,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primary),
        ),
      );
}

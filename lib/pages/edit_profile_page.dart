import 'package:flutter/material.dart';

import '../models/models.dart';

const _pagePadding = 16.0;
const _fieldSpacing = 16.0;
const _sectionSpacing = 24.0;
const _buttonSpacing = 12.0;

/// Halaman form untuk mengubah nama dan bio profil.
///
/// Saat disimpan, halaman ditutup dengan mengirim [Profile] baru ke halaman
/// sebelumnya. Jika dibatalkan, hasil yang dikirim adalah `null`.
class EditProfilePage extends StatefulWidget {
  final Profile profile;

  const EditProfilePage({super.key, required this.profile});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _bioController;

  @override
  void initState() {
    super.initState();
    // Isi awal form diambil dari data yang dikirim lewat constructor
    _nameController = TextEditingController(text: widget.profile.name);
    _bioController = TextEditingController(text: widget.profile.bio);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  /// Mengembalikan pesan error jika [value] kosong, atau `null` jika valid.
  String? _validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Nama tidak boleh kosong';
    }
    return null;
  }

  InputDecoration _decorationFor(String label) {
    return InputDecoration(
      labelText: label,
      border: const OutlineInputBorder(),
    );
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final updated = widget.profile.copyWith(
      name: _nameController.text.trim(),
      bio: _bioController.text.trim(),
    );

    // Tutup halaman SEKALIGUS kirim hasil ke halaman sebelumnya
    Navigator.pop(context, updated);
  }

  /// Menutup halaman tanpa hasil (hasil = null).
  void _cancel() => Navigator.pop(context);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Profil')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(_pagePadding),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: _decorationFor('Nama'),
                validator: _validateName,
              ),
              const SizedBox(height: _fieldSpacing),
              TextFormField(
                controller: _bioController,
                maxLines: 3,
                decoration: _decorationFor('Bio'),
              ),
              const SizedBox(height: _sectionSpacing),
              _ActionButtons(onCancel: _cancel, onSave: _save),
            ],
          ),
        ),
      ),
    );
  }
}

/// Baris tombol Batal dan Simpan pada form edit.
class _ActionButtons extends StatelessWidget {
  const _ActionButtons({required this.onCancel, required this.onSave});

  final VoidCallback onCancel;
  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton(
            onPressed: onCancel,
            child: const Text('Batal'),
          ),
        ),
        const SizedBox(width: _buttonSpacing),
        Expanded(
          child: FilledButton(onPressed: onSave, child: const Text('Simpan')),
        ),
      ],
    );
  }
}

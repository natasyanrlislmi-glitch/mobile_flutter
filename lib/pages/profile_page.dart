import 'package:flutter/material.dart';

import '../data/dummy_data.dart';
import '../models/models.dart';
import 'edit_profile_page.dart';
import 'project_detail_page.dart';

/// URL foto profil yang ditampilkan pada kartu profil.
const _avatarUrl = 'https://picsum.photos/seed/profile/300/300';

/// Halaman utama: menampilkan kartu profil dan daftar proyek.
class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  Profile _profile = defaultProfile;

  /// Membuka [page] dan mengembalikan hasil yang dikirim saat halaman ditutup.
  Future<T?> _push<T>(Widget page) {
    return Navigator.push<T>(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
  }

  void _openProjectDetail(Project project) {
    _push<void>(ProjectDetailPage(project: project));
  }

  Future<void> _openEditProfile() async {
    // await = tunggu sampai halaman Edit ditutup
    final result = await _push<Profile>(EditProfilePage(profile: _profile));

    // Dua pengaman: widget masih aktif? ada hasil (tidak dibatalkan)?
    if (!mounted || result == null) return;
    setState(() => _profile = result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kartu Profil Digital'),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: 'Edit profil',
            onPressed: _openEditProfile,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _ProfileHeader(profile: _profile),
          const SizedBox(height: 24),
          Text('Proyek', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: 8),
          for (final project in dummyProjects)
            _ProjectCard(
              project: project,
              onTap: () => _openProjectDetail(project),
            ),
        ],
      ),
    );
  }
}

/// Bagian atas kartu profil: foto, nama, dan bio.
class _ProfileHeader extends StatelessWidget {
  const _ProfileHeader({required this.profile});

  final Profile profile;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 48,
          backgroundImage: const NetworkImage(_avatarUrl),
          // Jika foto gagal dimuat (mis. tanpa internet), tampilkan warna dasar.
          onBackgroundImageError: (error, stackTrace) {},
        ),
        const SizedBox(height: 12),
        Text(
          profile.name,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: 8),
        Text(profile.bio, textAlign: TextAlign.center),
      ],
    );
  }
}

/// Kartu satu proyek pada daftar; [onTap] dipanggil saat kartu diketuk.
class _ProjectCard extends StatelessWidget {
  const _ProjectCard({required this.project, required this.onTap});

  final Project project;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.folder_open),
        title: Text(project.title),
        subtitle: Text(project.techStack.join(' • ')),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

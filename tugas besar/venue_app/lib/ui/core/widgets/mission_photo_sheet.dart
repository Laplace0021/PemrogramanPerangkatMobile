import 'package:flutter/material.dart';
import 'package:wonderpass/data/repositories/park_mission_repository.dart';
import 'package:wonderpass/domain/models/park_mission.dart';

/// Sheet bukti foto misi. Saat ini hanya UI: foto disimulasikan sebagai
/// placeholder (belum memakai kamera/galeri sungguhan).
Future<void> showMissionPhotoSheet(
  BuildContext context,
  ParkMission mission, {
  required ParkMissionRepository repo,
  String? zoneName,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (_) => _MissionPhotoSheet(
      mission: mission,
      zoneName: zoneName,
      repo: repo,
    ),
  );
}

class _MissionPhotoSheet extends StatefulWidget {
  final ParkMission mission;
  final String? zoneName;
  final ParkMissionRepository repo;
  const _MissionPhotoSheet({
    required this.mission,
    required this.repo,
    this.zoneName,
  });

  @override
  State<_MissionPhotoSheet> createState() => _MissionPhotoSheetState();
}

class _MissionPhotoSheetState extends State<_MissionPhotoSheet> {
  String? _photo;

  @override
  void initState() {
    super.initState();
    _photo = widget.mission.photoPath;
  }

  void _pick(String source) =>
      setState(() => _photo = 'mock://$source/${DateTime.now().millisecondsSinceEpoch}');

  void _submit() {
    final messenger = ScaffoldMessenger.of(context);
    widget.repo.submitMissionPhoto(widget.mission.id, _photo!);
    Navigator.of(context).pop();
    messenger.showSnackBar(SnackBar(
      content: Text('Misi selesai! +${widget.mission.pointsReward} poin 🎉'),
    ));
  }

  void _cancelMission() {
    final messenger = ScaffoldMessenger.of(context);
    widget.repo.toggleMission(widget.mission.id);
    Navigator.of(context).pop();
    messenger.showSnackBar(
      const SnackBar(content: Text('Bukti dihapus, misi dibatalkan.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final m = widget.mission;
    final done = m.isCompleted;

    return Padding(
      padding: EdgeInsets.fromLTRB(
          20, 0, 20, MediaQuery.of(context).viewInsets.bottom + 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(m.title,
              style: text.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text(
            [if (widget.zoneName != null) '📍 ${widget.zoneName}', '+${m.pointsReward} Poin']
                .join('  •  '),
            style: TextStyle(color: cs.primary, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          Text(m.description,
              style: text.bodyMedium?.copyWith(color: cs.onSurfaceVariant)),
          const SizedBox(height: 16),
          PhotoPlaceholder(path: _photo),
          const SizedBox(height: 16),
          if (!done) ...[
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pick('kamera'),
                    icon: const Icon(Icons.photo_camera_outlined),
                    label: const Text('Ambil Foto'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pick('galeri'),
                    icon: const Icon(Icons.upload_outlined),
                    label: const Text('Upload'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: _photo == null ? null : _submit,
              style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(48)),
              child: const Text('Kirim & Selesaikan Misi'),
            ),
          ] else
            OutlinedButton.icon(
              onPressed: _cancelMission,
              icon: const Icon(Icons.delete_outline),
              label: const Text('Hapus Bukti & Batalkan Misi'),
              style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(48),
                  foregroundColor: cs.error),
            ),
        ],
      ),
    );
  }
}

/// Pratinjau foto (placeholder). Null = belum ada foto.
class PhotoPlaceholder extends StatelessWidget {
  final String? path;
  const PhotoPlaceholder({super.key, required this.path});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final has = path != null;
    final fromCamera = path?.contains('kamera') ?? false;
    return AspectRatio(
      aspectRatio: 16 / 10,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: has
              ? LinearGradient(
                  colors: [cs.primary, cs.primaryContainer],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: has ? null : cs.surfaceContainerHighest,
          border: has
              ? null
              : Border.all(color: cs.outlineVariant, style: BorderStyle.solid),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(has ? Icons.image : Icons.add_a_photo_outlined,
                size: 44, color: has ? Colors.white : cs.onSurfaceVariant),
            const SizedBox(height: 8),
            Text(
              has
                  ? 'Pratinjau foto (${fromCamera ? 'kamera' : 'galeri'})'
                  : 'Belum ada foto bukti',
              style: TextStyle(
                  color: has ? Colors.white : cs.onSurfaceVariant,
                  fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}

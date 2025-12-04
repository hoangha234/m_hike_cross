import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

// Import các file cần thiết
import '../models/hike.dart';
import 'edit_hike.dart';
import 'observation_list.dart';
import '../db/app_db.dart';
import '../l10n/app_localizations.dart'; // <-- SỬA ĐỔI: Import CSDL

class ShowHikePage extends StatelessWidget {
  final Hike hike;

  const ShowHikePage({Key? key, required this.hike}) : super(key: key);

  // --- HÀM XỬ LÝ XÓA ---
  Future<void> _deleteHike(BuildContext context) async { // <-- SỬA ĐỔI: Thêm async
    final l10n = AppLocalizations.of(context)!;
    final bool? confirmDelete = await showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(l10n.confirmDelete),
          content: Text(l10n.confirmDeleteHike(hike.name)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(l10n.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(l10n.delete),
            ),
          ],
        );
      },
    );

    if (confirmDelete == true) {
      // <-- SỬA ĐỔI: Thêm logic xóa khỏi SQLite
      await DatabaseHelper.instance.deleteHike(hike.id!);

      if (context.mounted) {
        Navigator.pop(context, 'deleted');
      }
    }
  }

  // --- HÀM XỬ LÝ SỬA ---
  Future<void> _editHike(BuildContext context) async { // <-- SỬA ĐỔI: Thêm async
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditHikePage(hikeData: hike.toMap()),
      ),
    );

    if (result != null && result is Map<String, dynamic>) {
      // <-- SỬA ĐỔI: Xóa // TODO thừa (logic đã ở EditHikePage)
      final updatedHike = Hike.fromMap(result);
      if (context.mounted) {
        Navigator.pop(context, updatedHike);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(hike.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              _editHike(context); // Gọi hàm xử lý Sửa
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
              _deleteHike(context); // Gọi hàm xử lý Xóa
            },
          ),
        ],
      ),
      body: Builder(
        builder: (context) {
          final l10n = AppLocalizations.of(context)!;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Hiển thị các chi tiết của chuyến đi
                _buildDetailRow(l10n.hikeName, hike.name),
                _buildDetailRow(l10n.location, hike.location),
                _buildDetailRow(l10n.date, DateFormat('dd/MM/yyyy').format(hike.date)),
                _buildDetailRow(l10n.parking, hike.parkingAvailable ? l10n.yes : l10n.no),
                _buildDetailRow(l10n.length, '${hike.length} km'),
                _buildDetailRow(l10n.difficulty, hike.difficulty.displayName),

                if (hike.description != null && hike.description!.isNotEmpty)
                  _buildDetailRow(l10n.description, hike.description!),

                // <-- SỬA ĐỔI: Hiển thị 2 trường mới từ CSDL -->
                if (hike.weatherCondition != null && hike.weatherCondition!.isNotEmpty)
                  _buildDetailRow(l10n.weather, hike.weatherCondition!),

                if (hike.equipmentNeeded != null && hike.equipmentNeeded!.isNotEmpty)
                  _buildDetailRow(l10n.equipment, hike.equipmentNeeded!),
                // <-- KẾT THÚC SỬA ĐỔI -->

                const SizedBox(height: 20),

                // --- KHU VỰC QUAN SÁT (PHẦN C) ---
                Text(
                  l10n.observationsColon,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 10),
                Align(
                  alignment: Alignment.centerLeft,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ObservationListPage(hike: hike),
                        ),
                      );
                    },
                    icon: const Icon(Icons.list_alt),
                    label: Text(l10n.viewAddObservations),
                  ),
                ),
              ],
            ),
          );
        }
      ),
    );
  }

  // Widget helper - Updated to support dark mode
  Widget _buildDetailRow(String label, String value) {
    return Builder(
      builder: (context) {
        final theme = Theme.of(context);
        final isDark = theme.brightness == Brightness.dark;

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: isDark ? Colors.grey[400] : Colors.grey[700],
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: TextStyle(
                  fontSize: 18,
                  color: theme.textTheme.bodyLarge?.color,
                ),
              ),
              Divider(
                height: 20,
                thickness: 1,
                color: isDark ? Colors.grey[700] : Colors.grey[400],
              ),
            ],
          ),
        );
      }
    );
  }
}
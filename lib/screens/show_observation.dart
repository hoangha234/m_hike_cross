import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../l10n/app_localizations.dart';
import '../models/observation.dart';
import 'edit_observation.dart';
import '../db/app_db.dart';

class ShowObservationPage extends StatelessWidget {
  final Observation observation;

  const ShowObservationPage({Key? key, required this.observation}) : super(key: key);

  Future<void> _deleteObservation(BuildContext context) async {
    final l10n = AppLocalizations.of(context)!;
    final bool? confirmDelete = await showDialog(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: Text(l10n.confirmDelete),
          content: Text(l10n.confirmDeleteObservation(observation.observation)),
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
      await DatabaseHelper.instance.deleteObservation(observation.id!);

      if (context.mounted) {
        Navigator.pop(context, 'deleted');
      }
    }
  }

  Future<void> _editObservation(BuildContext context) async {
    final result = await Navigator.push<Observation>(
      context,
      MaterialPageRoute(
        builder: (context) => EditObservationPage(observation: observation),
      ),
    );

    if (result != null && result is Observation) {
      if (context.mounted) {
        Navigator.pop(context, result);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.observationDetails),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: l10n.edit,
            onPressed: () => _editObservation(context),
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            tooltip: l10n.delete,
            onPressed: () => _deleteObservation(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildDetailRow(l10n.observationLabel, observation.observation),
            _buildDetailRow(l10n.timeLabel, DateFormat('dd/MM/yyyy HH:mm').format(observation.time)),
            if (observation.comments != null && observation.comments!.isNotEmpty)
              _buildDetailRow(l10n.notesLabel, observation.comments!)
            else
              _buildDetailRow(l10n.notesLabel, l10n.noNotes),
            // Image section
            if (observation.imagePath != null && observation.imagePath!.isNotEmpty)
              _buildImageSection(context, l10n, observation.imagePath!)
            else
              _buildDetailRow(l10n.imageLabel, l10n.noImage),
          ],
        ),
      ),
    );
  }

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

  Widget _buildImageSection(BuildContext context, AppLocalizations l10n, String imagePath) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l10n.imageLabel,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: isDark ? Colors.grey[400] : Colors.grey[700],
            ),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(8.0),
            child: Image.file(
              File(imagePath),
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 200,
                  color: Colors.grey[300],
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.broken_image, size: 48, color: Colors.grey[600]),
                        const SizedBox(height: 8),
                        Text(
                          'Image not found',
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ),
                );
              },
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
}

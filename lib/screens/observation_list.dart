// lib/screens/observation_list_page.dart
import 'package:cross_app_cw/screens/show_observation.dart';
import 'package:flutter/material.dart';
import '../l10n/app_localizations.dart';
import '../../models/hike.dart';
import '../../models/observation.dart';
import 'add_observation.dart';
import '../db/app_db.dart';




class ObservationListPage extends StatefulWidget {
  final Hike hike;

  const ObservationListPage({Key? key, required this.hike}) : super(key: key);

  @override
  State<ObservationListPage> createState() => _ObservationListPageState();
}

class _ObservationListPageState extends State<ObservationListPage> {
  List<Observation> _observations = [];

  @override
  void initState() {
    super.initState();
    _fetchObservations();
  }

  // --- SỬA ĐỔI: Hàm này giờ gọi CSDL ---
  Future<void> _fetchObservations() async { // <-- Thêm 'async'
    // Xóa dữ liệu mẫu
    // setState(() { ... });

    // <-- GỌI CSDL: Lấy tất cả observation cho chuyến đi này
    final data = await DatabaseHelper.instance.getObservationsForHike(widget.hike.id!);

    // Cập nhật UI
    setState(() {
      _observations = data;
    });
  }

  // --- SỬA ĐỔI: Tải lại CSDL sau khi Thêm ---
  void _navigateToAddObservation() async {
    final newObservation = await Navigator.push<Observation>(
      context,
      MaterialPageRoute(
        builder: (context) => AddObservationPage(hikeId: widget.hike.id!),
      ),
    );

    // Nếu người dùng thêm và quay lại
    if (newObservation != null) {
      // Tải lại toàn bộ danh sách từ CSDL
      await _fetchObservations();
    }
  }

  // --- SỬA ĐỔI: Tải lại CSDL sau khi Sửa/Xóa ---
  void _navigateToObservationDetail(Observation observation, int index) async {
    final result = await Navigator.push<dynamic>(
      context,
      MaterialPageRoute(
        builder: (context) => ShowObservationPage(observation: observation),
      ),
    );

    // Xử lý kết quả trả về
    if (result == 'deleted' || result is Observation) {
      // Thay vì sửa list local, ta tải lại CSDL
      await _fetchObservations();

      if (context.mounted) {
        if (result == 'deleted') {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(AppLocalizations.of(context)!.observationDeleted)),
          );
        } else if (result is Observation) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(AppLocalizations.of(context)!.observationUpdated)),
          );
        }
      }
    }
  }
  // --- KẾT THÚC SỬA ĐỔI ---

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppLocalizations.of(context)!.observations),
      ),
      body: Column(
        children: [
          // 1. Thông tin chuyến đi
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.hike.name,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.hike.location,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.grey[700]),
                  ),
                ],
              ),
            ),
          ),

          // 2. Danh sách các quan sát
          Expanded(
            child: _observations.isEmpty
                ? Center(
              child: Text(
                AppLocalizations.of(context)!.noObservationsYet,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            )
                : ListView.builder(
              itemCount: _observations.length,
              itemBuilder: (context, index) {
                final observation = _observations[index];
                return _ObservationListItem(
                  observation: observation,
                  onTap: () => _navigateToObservationDetail(observation, index),
                );
              },
            ),
          ),

          // 3. Nút Add Observation
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: _navigateToAddObservation,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
              child: Text(
                AppLocalizations.of(context)!.addObservation,
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Widget private cho 1 item trong danh sách (Giữ nguyên)
class _ObservationListItem extends StatelessWidget {
  final Observation observation;
  final VoidCallback onTap;

  const _ObservationListItem({
    Key? key,
    required this.observation,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(color: Colors.grey[300]!, width: 1),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context)!.observation,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(color: Colors.grey[600]),
            ),
            const SizedBox(height: 4),
            Text(
              observation.observation,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 4),
            Text(
              observation.formattedTime,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey[700]),
            ),
          ],
        ),
      ),
    );
  }
}
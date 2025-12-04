// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get appTitle => 'M-Hike';

  @override
  String get settings => 'Cài đặt';

  @override
  String get darkMode => 'Chế độ tối';

  @override
  String get language => 'Ngôn ngữ';

  @override
  String get searchHint => 'Tìm theo tên, vị trí...';

  @override
  String get noHikesYet => 'Chưa có chuyến đi nào.';

  @override
  String get noHikesFound => 'Không tìm thấy chuyến đi nào.';

  @override
  String get resetDatabaseTooltip => 'Reset lại cơ sở dữ liệu';

  @override
  String get addHikeTooltip => 'Thêm chuyến đi mới';

  @override
  String get observations => 'Quan sát';

  @override
  String get observationDeleted => 'Đã xóa quan sát.';

  @override
  String get observationUpdated => 'Đã cập nhật quan sát.';

  @override
  String get noObservationsYet => 'Chưa có quan sát nào.';

  @override
  String get addObservation => 'Thêm quan sát';

  @override
  String get observation => 'Quan sát';

  @override
  String get addNewObservation => 'Thêm Quan Sát Mới';

  @override
  String get observationExample => '*Quan sát (ví dụ: Thấy hươu)';

  @override
  String get observationEmptyError => 'Quan sát không được để trống';

  @override
  String get timeOfObservation => '*Thời gian quan sát';

  @override
  String get additionalNotes => 'Ghi chú thêm (Không bắt buộc)';

  @override
  String get saveObservation => 'LƯU QUAN SÁT';

  @override
  String get observationDetails => 'Chi tiết Quan sát';

  @override
  String get confirmDelete => 'Xác nhận Xóa';

  @override
  String confirmDeleteObservation(Object observationName) {
    return 'Bạn có chắc chắn muốn xóa quan sát này: \"$observationName\"?';
  }

  @override
  String get cancel => 'Hủy';

  @override
  String get delete => 'Xóa';

  @override
  String get edit => 'Sửa';

  @override
  String get observationLabel => 'Quan sát:';

  @override
  String get timeLabel => 'Thời gian:';

  @override
  String get notesLabel => 'Ghi chú:';

  @override
  String get noNotes => '(Không có)';

  @override
  String get editObservation => 'Sửa quan sát';

  @override
  String get saveChanges => 'Lưu thay đổi';

  @override
  String get addImage => 'Thêm ảnh';

  @override
  String get selectImage => 'Chọn ảnh';

  @override
  String get imageLabel => 'Hình ảnh:';

  @override
  String get noImage => '(Không có hình ảnh)';

  @override
  String get changeImage => 'Đổi ảnh';

  @override
  String get removeImage => 'Xóa ảnh';

  @override
  String get addNewHike => 'Thêm Chuyến Đi Mới';

  @override
  String get confirmAdd => 'Xác nhận thêm mới';

  @override
  String get confirmAddHike =>
      'Bạn có chắc chắn muốn thêm chuyến đi này không?';

  @override
  String get add => 'Thêm';

  @override
  String get hikeSaved => 'Đã lưu chuyến đi mới!';

  @override
  String get hikeNameLabel => '*Tên chuyến đi (ví dụ: Snowdon)';

  @override
  String get hikeNameEmpty => 'Tên chuyến đi không được để trống';

  @override
  String get locationLabel => '*Vị trí (ví dụ: Wales)';

  @override
  String get locationEmpty => 'Vị trí không được để trống';

  @override
  String get selectDate => '*Chọn ngày đi:';

  @override
  String get dateEmpty => 'Ngày đi không được để trống';

  @override
  String get parkingAvailable => '*Có chỗ đỗ xe?';

  @override
  String get yes => 'Có';

  @override
  String get no => 'Không';

  @override
  String get lengthLabel => '*Độ dài (km)';

  @override
  String get lengthEmpty => 'Độ dài không được để trống';

  @override
  String get enterValidNumber => 'Vui lòng nhập số hợp lệ';

  @override
  String get difficultyLabel => '*Độ khó';

  @override
  String get difficultyEmpty => 'Độ khó không được để trống';

  @override
  String get descriptionLabel => 'Mô tả (Không bắt buộc)';

  @override
  String get weatherLabel => 'Điều kiện thời tiết (ví dụ: Nắng, nhiều mây)';

  @override
  String get equipmentLabel => 'Trang bị (ví dụ: Nước, Áo khoác, Bản đồ)';

  @override
  String get continueButton => 'TIẾP TỤC';

  @override
  String confirmDeleteHike(Object hikeName) {
    return 'Bạn có chắc chắn muốn xóa chuyến đi \"$hikeName\"?';
  }

  @override
  String get hikeName => 'Tên chuyến đi:';

  @override
  String get location => 'Vị trí:';

  @override
  String get date => 'Ngày đi:';

  @override
  String get parking => 'Có chỗ đỗ xe:';

  @override
  String get length => 'Độ dài:';

  @override
  String get difficulty => 'Độ khó:';

  @override
  String get description => 'Mô tả:';

  @override
  String get weather => 'Thời tiết:';

  @override
  String get equipment => 'Trang bị:';

  @override
  String get observationsColon => 'Các quan sát:';

  @override
  String get viewAddObservations => 'Xem & Thêm Quan Sát';

  @override
  String get editHike => 'Sửa Chuyến Đi';

  @override
  String get confirmUpdate => 'Xác nhận cập nhật';

  @override
  String get confirmUpdateHike =>
      'Bạn có chắc chắn muốn lưu các thay đổi này không?';

  @override
  String get save => 'Lưu';

  @override
  String get hikeUpdated => 'Đã cập nhật chuyến đi!';
}

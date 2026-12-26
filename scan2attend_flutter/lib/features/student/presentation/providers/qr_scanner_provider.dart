import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/attendance_response.dart';
import '../../data/models/mark_attendance_request.dart';
import '../../data/repositories/student_repository_impl.dart';

part 'qr_scanner_provider.freezed.dart';
part 'qr_scanner_provider.g.dart';

@freezed
class QRScannerState with _$QRScannerState {
  const factory QRScannerState.idle() = _Idle;
  const factory QRScannerState.scanning() = _Scanning;
  const factory QRScannerState.submitting() = _Submitting;
  const factory QRScannerState.success(AttendanceResponseModel response) = _Success;
  const factory QRScannerState.failure(String errorMessage) = _Failure;
}

@riverpod
class QRScanner extends _$QRScanner {
  @override
  QRScannerState build() {
    return const QRScannerState.idle();
  }

  void startScanning() {
    state = const QRScannerState.scanning();
  }

  void reset() {
    state = const QRScannerState.idle();
  }

  Future<void> submitQRToken(String qrToken) async {
    state = const QRScannerState.submitting();
    try {
      final repository = ref.read(studentRepositoryProvider);
      final request = MarkAttendanceRequestModel(qrToken: qrToken);
      final response = await repository.markAttendance(request);
      state = QRScannerState.success(response);
    } catch (e) {
      final errorMsg = e.toString()
          .replaceFirst('Exception: ', '')
          .replaceFirst('ValidationException: ', '')
          .replaceFirst('NetworkException: ', '')
          .replaceFirst('ServerException: ', '');
      state = QRScannerState.failure(errorMsg);
    }
  }
}

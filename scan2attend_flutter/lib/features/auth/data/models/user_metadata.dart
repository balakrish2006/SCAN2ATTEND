import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_metadata.freezed.dart';
part 'user_metadata.g.dart';

@freezed
class UserMetadata with _$UserMetadata {
  const factory UserMetadata({
    required int userId,
    required String email,
    required String firstName,
    required String lastName,
  }) = _UserMetadata;

  factory UserMetadata.fromJson(Map<String, dynamic> json) => _$UserMetadataFromJson(json);
}

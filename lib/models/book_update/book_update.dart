import 'package:flutter_study/models/enums/update_kind.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'book_update.freezed.dart';
part 'book_update.g.dart';

/// What the book says that is no longer the whole story, with its source.
@freezed
abstract class BookUpdate with _$BookUpdate {
  const factory BookUpdate({
    required UpdateKind kind,
    required String since,
    required String text,
    required String url,
  }) = _BookUpdate;

  factory BookUpdate.fromJson(Map<String, dynamic> json) =>
      _$BookUpdateFromJson(json);
}

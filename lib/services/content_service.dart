import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_study/misc/constants.dart';
import 'package:flutter_study/models/chapter/chapter.dart';

abstract interface class ContentService {
  Future<Chapter> fetchChapter(int number);
}

class ContentServiceImpl implements ContentService {
  const ContentServiceImpl({required this.bundle});

  final AssetBundle bundle;

  @override
  Future<Chapter> fetchChapter(int number) async {
    final id = number.toString().padLeft(2, '0');
    final json = await bundle.loadString(
      '${K.contentFolder}/chapter_$id.json',
      cache: false,
    );
    return Chapter.fromJson(jsonDecode(json) as Map<String, dynamic>);
  }
}


import 'dart:convert';

import 'package:flutter/services.dart';

import 'package:template/core/error/result.dart';
import 'package:template/core/network/base_repository.dart';
import 'package:template/core/utils/json.dart';
import 'package:template/features/posts/data/models/post_model.dart';
import 'package:template/features/posts/domain/entities/post_entity.dart';
import 'package:template/features/posts/domain/repositories/posts_repository.dart';

class PostsDummyRepositoryImpl with BaseRepository implements PostsRepository {
  static const _latency = Duration(milliseconds: 500);
  static const _jsonPath = 'assets/data/posts.json';

  @override
  Future<Result<List<PostEntity>>> getPosts() => guard(() async {
    await Future<void>.delayed(_latency);

    final jsonString = await rootBundle.loadString(_jsonPath);
    return Json.list(
      jsonDecode(jsonString),
      PostModel.fromJson,
    ).map((model) => model.toEntity()).toList();
  });
}

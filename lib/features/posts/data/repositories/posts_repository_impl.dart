import 'package:dio/dio.dart';

import 'package:template/core/api/api_endpoints.dart';
import 'package:template/core/error/result.dart';
import 'package:template/core/network/base_repository.dart';
import 'package:template/core/network/cancel_tag.dart';
import 'package:template/core/network/request_options_keys.dart';
import 'package:template/core/utils/json.dart';
import 'package:template/features/posts/data/models/post_model.dart';
import 'package:template/features/posts/data/remote/posts_remote-source.dart';
import 'package:template/features/posts/domain/entities/post_entity.dart';
import 'package:template/features/posts/domain/repositories/posts_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:template/core/network/base_repository.dart';

import 'package:template/features/posts/domain/entities/post_entity.dart';
import 'package:template/features/posts/domain/repositories/posts_repository.dart';

class PostsRepositoryImpl with BaseRepository implements PostsRepository {
  final Dio _dio;

  PostsRepositoryImpl(this._dio);

  @override
  Future<Result<List<PostEntity>>> getPosts() => guard(() async {
    final response = await _dio.get<dynamic>(
      ApiEndpoints.posts,
      options: Options(extra: {RequestKeys.cancelTag: CancelTag.posts}),
    );
    return Json.list(
      response.data,
      PostModel.fromJson,
    ).map((model) => model.toEntity()).toList();
  });
}



class PostsFirebaseRepositoryImpl
    with BaseRepository
    implements PostsRepository {
  final PostsRemoteDataSource _remoteDataSource;
  // final FirebaseAuth _firebaseAuth;

  PostsFirebaseRepositoryImpl(
    this._remoteDataSource,
    // this._firebaseAuth,
  );

  @override
  Future<Result<List<PostEntity>>> getPosts() => guard(() async {
    //---UCOMMENT THIS CODE IF YOU WANT EXCLUDE THE POSTS BY THE USER WHO IS ACCESSING 
    // final user = _firebaseAuth.currentUser;

    // if (user == null) {
    //   throw Exception('User is not authenticated.');
    // }

    final models = await _remoteDataSource.getPosts(
      // currentUserId: user.uid,
    );

    return models.map((model) => model.toEntity()).toList();
  });
}


import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:template/features/posts/data/models/post_model.dart';

class PostsRemoteDataSource {
  final FirebaseFirestore _firestore;

  PostsRemoteDataSource(this._firestore);

  Future<List<PostModel>> getPosts(
    // required String currentUserId,
  ) async {
    final snapshot = await _firestore
        .collection('posts')
        .orderBy('createdAt', descending: true)
        .get();
    //---UCOMMENT THIS CODE IF YOU WANT EXCLUDE THE POSTS BY THE USER WHO IS ACCESSING 
    // return snapshot.docs
    //     .where((doc) => doc.data()['userId'] != currentUserId)
    //     .map((doc) {
    //       final data = doc.data();

        //   return PostModel.fromJson({
        //     ...data,
        //     'id': doc.id,
        //     'createdAt': (data['createdAt'] as Timestamp)
        //         .toDate()
        //         .toIso8601String(),
        //   });
        // })
        // .toList();
        return snapshot.docs.map((doc) {
    return PostModel.fromJson({
      ...doc.data(),
      'id': doc.id,
    });
  }).toList();
  }
}

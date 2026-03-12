import 'package:chatapp/features/Home/model/message_model.dart';
import 'package:chatapp/features/Home/repositories/chat_remote_repository.dart';
import 'package:chatapp/core/currentuserprovider.dart';
import 'package:chatapp/core/providers/pickimagenotifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

final messageProvider = StreamProvider<List<MessageModel>?>((ref) {
  final firebaseoperation = ref.watch(firebaseServiceProvider);
  return firebaseoperation.getDataFromFirestore();
});

final uploadProvider = AsyncNotifierProvider<UploadToFirebaseFirestore, void>(
  UploadToFirebaseFirestore.new,
);

class UploadToFirebaseFirestore extends AsyncNotifier<void> {
  @override
  FutureOr<void> build() {}

  Future<void> uploadToFirestore({required String text}) async {
    try {
      state = AsyncLoading();
      final service = ref.read(firebaseServiceProvider);
      await service.uploadToFirestore(
        text: text,
        currentUserId: ref.read(currentuser),
        imagedata: ref.read(imageProvider),
      );
      ref.watch(imageProvider)!.clear();
      state = AsyncData(null);
    } catch (e, stacktrace) {
      state = AsyncError(e, stacktrace);
    }
  }
}

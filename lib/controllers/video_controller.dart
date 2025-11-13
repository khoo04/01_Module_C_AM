import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:module_c_am/models/video_model.dart';
import 'package:video_player/video_player.dart';

class VideoController extends GetxController {
  final isLoading = true.obs;
  final videos = <VideoModel>[].obs;
  final selectedVideo = Rx<VideoModel?>(null);

  late final VideoPlayerController videoPlayerController;

  Future<void> loadVideos() async {
    final client = http.Client();
    try {
      final res =
          await client.get(Uri.parse("http://localhost:8081/api/videos"));

      if (res.statusCode == 200) {
        final decodedRes = jsonDecode(res.body);
        final data =
            List<Map<String, dynamic>>.from(decodedRes['data']['items']);
        final gData = data.map((e) => VideoModel.fromJson(e)).toList();

        selectedVideo.value = gData.first;

        videoPlayerController = VideoPlayerController.networkUrl(
            Uri.parse(selectedVideo.value!.videoUrl));
        await videoPlayerController.initialize();

        videos.assignAll(gData);
        isLoading.value = false;
      }
    } finally {
      client.close();
    }
  }

  void setSelected(VideoModel model) {
    selectedVideo.value = model;
  }
}

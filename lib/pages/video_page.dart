import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:module_c_am/controllers/video_controller.dart';
import 'package:module_c_am/styles/app_style.dart';
import 'package:video_player/video_player.dart';

class VideoPage extends StatefulWidget {
  const VideoPage({super.key});

  @override
  State<VideoPage> createState() => _VideoPageState();
}

class _VideoPageState extends State<VideoPage> {
  late final VideoController _controller = Get.find<VideoController>();

  @override
  void initState() {
    super.initState();
    _controller.loadVideos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text("Videos"),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
          child: Obx(() {
            if (_controller.isLoading.value) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            return Column(
              children: [
                Expanded(
                    child: Column(
                  spacing: 10.0,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _controller.videoPlayerController.value.isInitialized
                        ? Expanded(
                            child:
                                VideoPlayer(_controller.videoPlayerController),
                          )
                        : Container(),
                    const Expanded(child: Placeholder()),
                    Text(
                      _controller.selectedVideo.value!.title,
                      style: AppStyle.bold.copyWith(fontSize: 20),
                    ),
                    Row(
                      spacing: 16.0,
                      children: [
                        Row(
                          spacing: 4.0,
                          children: [
                            const Icon(Icons.lock_clock),
                            Text(_controller.selectedVideo.value!.duration
                                .toString())
                          ],
                        ),
                        Row(
                          spacing: 4.0,
                          children: [
                            const Icon(Icons.remove_red_eye_sharp),
                            Text(_controller.selectedVideo.value!.views
                                .toString())
                          ],
                        )
                      ],
                    ),
                    Text(_controller.selectedVideo.value!.description),
                  ],
                )),
                const SizedBox(height: 16),
                SizedBox(
                  height: 250,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "More Videos",
                        style: AppStyle.bold
                            .copyWith(color: Colors.black, fontSize: 24),
                      ),
                      Expanded(
                        child: ListView.separated(
                          separatorBuilder: (context, index) => const SizedBox(
                            width: 8,
                          ),
                          itemBuilder: (context, index) {
                            int skipIndex = _controller.videos.indexWhere(
                                (video) =>
                                    video.id ==
                                    _controller.selectedVideo.value!.id);
                            if (index == skipIndex) {
                              return const SizedBox.shrink();
                            }
                            final video = _controller.videos[index];
                            return GestureDetector(
                              onTap: () {
                                _controller.setSelected(video);
                              },
                              child: Card(
                                clipBehavior: Clip.antiAlias,
                                child: SizedBox(
                                  width: 250,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Stack(
                                          fit: StackFit.expand,
                                          children: [
                                            Image.network(
                                              video.thumbnailUrl,
                                              fit: BoxFit.cover,
                                              height: 100,
                                              width: 250,
                                            ),
                                            Positioned(
                                                right: 12,
                                                bottom: 12,
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                      color: Colors.black,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12.0)),
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                      vertical: 4.0,
                                                      horizontal: 8.0),
                                                  child: Text(
                                                    video.duration.toString(),
                                                    style: AppStyle.normal
                                                        .copyWith(
                                                      color: Colors.white,
                                                    ),
                                                  ),
                                                ))
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          spacing: 4.0,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              video.title,
                                              style: AppStyle.bold
                                                  .copyWith(fontSize: 16),
                                            ),
                                            Row(
                                              spacing: 8.0,
                                              children: [
                                                const Icon(
                                                  Icons.visibility,
                                                  size: 16,
                                                ),
                                                Text(video.views.toString())
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                          itemCount: _controller.videos.length,
                          scrollDirection: Axis.horizontal,
                        ),
                      )
                    ],
                  ),
                )
              ],
            );
          }),
        ));
  }
}

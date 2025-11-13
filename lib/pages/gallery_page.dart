import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:module_c_am/controllers/gallery_controller.dart';
import 'package:module_c_am/models/gallery_model.dart';
import 'package:module_c_am/styles/app_style.dart';

class GalleryPage extends StatefulWidget {
  const GalleryPage({super.key});

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  late final _controller = Get.find<GalleryController>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _controller.loadGalleryData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: const Text("Gallery Page"),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          child: Obx(
            () {
              if (_controller.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }
              return GridView.count(
                mainAxisSpacing: 8.0,
                crossAxisSpacing: 8.0,
                crossAxisCount: 3,
                children: List.generate(_controller.gallery.length, (index) {
                  final item = _controller.gallery[index];
                  return _buildGalleryCard(item);
                }),
              );
            },
          ),
        ));
  }

  Widget _buildGalleryCard(GalleryModel item) {
    return GestureDetector(
      onTap: () {
        Get.dialog(Stack(
          fit: StackFit.expand,
          children: [
            Image.network(
              item.url,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
          ],
        ));                         
      },
      onLongPress: () {
        Get.dialog(Dialog(
          child: Container(
            width: 450,
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.caption,
                  style: AppStyle.bold.copyWith(fontSize: 28),
                ),
                const SizedBox(height: 8),
                const ListTile(
                  title: Text("Share this photo"),
                  leading: Icon(Icons.share),
                ),
                const ListTile(
                  title: Text("Save to device"),
                  leading: Icon(Icons.download),
                ),
                const ListTile(
                  title: Text("Edit / Annotate"),
                  leading: Icon(Icons.edit),
                ),
              ],
            ),
          ),
        ));
      },
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              item.url,
              fit: BoxFit.cover,
              height: 230,
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  spacing: 4.0,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.caption,
                      style: AppStyle.bold.copyWith(fontSize: 22),
                    ),
                    Row(
                      spacing: 8.0,
                      children: [
                        const Icon(
                          Icons.person,
                          size: 16,
                        ),
                        Text(item.uploader)
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          spacing: 8.0,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.remove_red_eye,
                              size: 16,
                            ),
                            Text(item.views.toString())
                          ],
                        ),
                        Row(
                          spacing: 8.0,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              item.isLiked
                                  ? Icons.favorite
                                  : Icons.favorite_outline,
                              size: 16,
                              color: item.isLiked ? Colors.red : Colors.black,
                            ),
                            Text(item.popularity.toString()),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

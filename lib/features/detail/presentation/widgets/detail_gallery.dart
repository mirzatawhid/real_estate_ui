import 'package:feature_real_estate_app/core/utils/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';

class RealEstateGallery extends StatelessWidget {
  final List<String> assetImages;

  const RealEstateGallery({super.key, required this.assetImages});

  @override
  Widget build(BuildContext context) {
    final displayCount = assetImages.length > 4 ? 4 : assetImages.length;
    final extraCount = assetImages.length - displayCount;

    return Row(
      children: List.generate(displayCount, (index) {
        bool isLastVisible = index == displayCount - 1 && extraCount > 0;
        return Expanded(
          child: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FullScreenGallery(
                    images: assetImages,
                    initialIndex: index,
                  ),
                ),
              );
            },
            child: Stack(
              children: [
                Container(
                  padding: EdgeInsets.all(ResponsiveHelper.getAdaptiveSpacing(context, 4)),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.asset(
                      assetImages[index],
                      height: 100,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  ),
                ),
                if (isLastVisible)
                  Container(
                    margin: EdgeInsets.all(ResponsiveHelper.getAdaptiveSpacing(context, 4)),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(ResponsiveHelper.getAdaptiveSpacing(context, 12)),
                    ),
                    height: 100,
                    alignment: Alignment.center,
                    child: Text(
                      '+$extraCount',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

class FullScreenGallery extends StatelessWidget {
  final List<String> images;
  final int initialIndex;

  const FullScreenGallery({
    super.key,
    required this.images,
    required this.initialIndex,
  });

  @override
  Widget build(BuildContext context) {
    PageController controller = PageController(initialPage: initialIndex);

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: PhotoViewGallery.builder(
        pageController: controller,
        itemCount: images.length,
        builder: (context, index) {
          return PhotoViewGalleryPageOptions(
            imageProvider: AssetImage(images[index]),
            minScale: PhotoViewComputedScale.contained,
            maxScale: PhotoViewComputedScale.covered * 2,
          );
        },
        backgroundDecoration: const BoxDecoration(color: Colors.black),
      ),
    );
  }
}

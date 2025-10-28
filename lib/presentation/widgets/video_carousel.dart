import 'package:flutter/material.dart';
import '../../data/models/category_model.dart';
import '../../data/models/video_model.dart';
import 'video_thumbnail.dart';

class VideoCarousel extends StatelessWidget {
  final Category category;
  final Function(Video, List<Video>) onVideoTap;

  const VideoCarousel({
    super.key,
    required this.category,
    required this.onVideoTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            category.name,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(
          height: 220,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: category.videos.length,
            itemBuilder: (context, index) {
              final video = category.videos[index];
              return VideoThumbnail(
                video: video,
                onTap: () => onVideoTap(video, category.videos),
              );
            },
          ),
        ),
      ],
    );
  }
}

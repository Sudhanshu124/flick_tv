import 'package:flic_tv_assignment/data/models/category_model.dart';
import 'package:flic_tv_assignment/data/models/video_model.dart';

abstract class VideoRepository {
  Future<List<Category>> getCategories();
  Future<List<Video>> getAllVideos();
  Future<Video?> getVideoById(String id);
}

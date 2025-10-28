import 'dart:convert';
import 'package:flic_tv_assignment/data/models/category_model.dart';
import 'package:flic_tv_assignment/data/models/video_model.dart';
import 'package:flic_tv_assignment/domain/repositories/video_repository.dart';
import 'package:flutter/services.dart';

class VideoRepositoryImpl implements VideoRepository {
  @override
  Future<List<Category>> getCategories() async {
    try {
      final String response = await rootBundle.loadString(
        'assets/mock_data.json',
      );
      final Map<String, dynamic> data = json.decode(response);

      final List<dynamic> categoriesJson = data['categories'] as List;
      return categoriesJson
          .map((json) => Category.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to load categories: $e');
    }
  }

  @override
  Future<List<Video>> getAllVideos() async {
    try {
      final categories = await getCategories();
      final List<Video> allVideos = [];

      for (var category in categories) {
        allVideos.addAll(category.videos);
      }

      return allVideos;
    } catch (e) {
      throw Exception('Failed to load videos: $e');
    }
  }

  @override
  Future<Video?> getVideoById(String id) async {
    try {
      final videos = await getAllVideos();
      return videos.firstWhere((video) => video.id == id);
    } catch (e) {
      return null;
    }
  }
}

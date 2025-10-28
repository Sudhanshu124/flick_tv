import 'package:equatable/equatable.dart';
import '../../../data/models/video_model.dart';

abstract class VideoPlayerState extends Equatable {
  const VideoPlayerState();

  @override
  List<Object?> get props => [];
}

class VideoPlayerInitial extends VideoPlayerState {}

class VideoPlayerLoading extends VideoPlayerState {
  final int currentIndex;

  const VideoPlayerLoading(this.currentIndex);

  @override
  List<Object?> get props => [currentIndex];
}

class VideoPlayerReady extends VideoPlayerState {
  final List<Video> videos;
  final int currentIndex;
  final bool isPlaying;

  const VideoPlayerReady({
    required this.videos,
    required this.currentIndex,
    this.isPlaying = true,
  });

  VideoPlayerReady copyWith({
    List<Video>? videos,
    int? currentIndex,
    bool? isPlaying,
  }) {
    return VideoPlayerReady(
      videos: videos ?? this.videos,
      currentIndex: currentIndex ?? this.currentIndex,
      isPlaying: isPlaying ?? this.isPlaying,
    );
  }

  @override
  List<Object?> get props => [videos, currentIndex, isPlaying];
}

class VideoPlayerError extends VideoPlayerState {
  final String message;

  const VideoPlayerError(this.message);

  @override
  List<Object?> get props => [message];
}

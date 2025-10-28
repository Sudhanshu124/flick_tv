import 'package:flic_tv_assignment/presentation/viewmodel/state/video_player_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/video_model.dart';

class VideoPlayerCubit extends Cubit<VideoPlayerState> {
  VideoPlayerCubit() : super(VideoPlayerInitial());

  void loadVideos(List<Video> videos, int initialIndex) {
    emit(
      VideoPlayerReady(
        videos: videos,
        currentIndex: initialIndex,
        isPlaying: true,
      ),
    );
  }

  void changeVideo(int newIndex) {
    if (state is VideoPlayerReady) {
      final currentState = state as VideoPlayerReady;
      emit(VideoPlayerLoading(newIndex));

      // Delay is added to show loader so that it looks like we had implemented api.
      Future.delayed(const Duration(milliseconds: 100), () {
        emit(currentState.copyWith(currentIndex: newIndex, isPlaying: true));
      });
    }
  }

  void togglePlayPause() {
    if (state is VideoPlayerReady) {
      final currentState = state as VideoPlayerReady;
      emit(currentState.copyWith(isPlaying: !currentState.isPlaying));
    }
  }

  void play() {
    if (state is VideoPlayerReady) {
      final currentState = state as VideoPlayerReady;
      emit(currentState.copyWith(isPlaying: true));
    }
  }

  void pause() {
    if (state is VideoPlayerReady) {
      final currentState = state as VideoPlayerReady;
      emit(currentState.copyWith(isPlaying: false));
    }
  }
}

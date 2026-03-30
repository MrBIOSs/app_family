import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:video_player/video_player.dart';

import '../../../../ui/constants/app_images.dart';

class VideoIntroStep extends StatefulWidget {
  const VideoIntroStep({super.key});

  @override
  State<VideoIntroStep> createState() => _VideoIntroStepState();
}

class _VideoIntroStepState extends State<VideoIntroStep> {
  static const _videoUrl = 'https://flutter.github.io/assets-for-api-docs/assets/videos/butterfly.mp4';
  late VideoPlayerController _controller;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState() ;
    _initializeVideo();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 500,
      width: .infinity,
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: .circular(38),
      ),
      child: ClipRRect(
        borderRadius: .circular(38),
        child: _isInitialized
            ? GestureDetector(
          onTap: _togglePlay,
          child: Stack(
            fit: .expand,
            children: [
              FittedBox(
                fit: .cover,
                clipBehavior: .hardEdge,
                child: SizedBox(
                  width: _controller.value.size.width,
                  height: _controller.value.size.height,
                  child: VideoPlayer(_controller),
                ),
              ),
              Center(
                child: AnimatedOpacity(
                  opacity: _controller.value.isPlaying ? 0.0 : 1.0,
                  duration: const Duration(milliseconds: 200),
                  child: Container(
                    padding: const .only(top: 16, bottom: 16, left: 18, right: 14),
                    decoration: BoxDecoration(
                      color: Colors.black38,
                      shape: .circle,
                      border: .all(color: Colors.white, width: 1),
                    ),
                    child: SvgPicture.asset(AppImages.playSvg),
                  ),
                ),
              ),
            ],
          ),
        )
            : const Center(
          child: CircularProgressIndicator(color: Colors.white),
        ),
      ),
    );
  }

  Future<void> _initializeVideo() async {
    _controller = VideoPlayerController.networkUrl(Uri.parse(_videoUrl));

    try {
      await _controller.initialize();
      await _controller.setLooping(true);
      await _controller.setVolume(0);

      if (mounted) {
        setState(() {
          _isInitialized = true;
        });
      }
    } catch (e) {
      debugPrint('Ошибка инициализации видео: $e');
    }
  }

  void _togglePlay() {
    setState(() {
      _controller.value.isPlaying ? _controller.pause() : _controller.play();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
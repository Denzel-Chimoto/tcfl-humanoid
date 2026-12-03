import 'dart:async';
import 'package:flutter/material.dart';import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';

class AdSlideshow extends StatefulWidget {
  final List<String> assets;
  final Duration imageDuration;

  const AdSlideshow({
    super.key,
    required this.assets,
    this.imageDuration = const Duration(seconds: 10),
  });

  @override
  State<AdSlideshow> createState() => _AdSlideshowState();
}

class _AdSlideshowState extends State<AdSlideshow> {
  int index = 0;

  VideoPlayerController? currentVC;
  ChewieController? currentChewie;

  VideoPlayerController? nextVC;
  ChewieController? nextChewie;

  Timer? imageTimer;
  bool ready = false;

  @override
  Future<void> didChangeDependencies() async {
    super.didChangeDependencies();
    await preloadCurrentAndNext();
  }

  @override
  Future<void> dispose() async {
    imageTimer?.cancel();
    await currentVC?.dispose();
    currentChewie?.dispose();
    await nextVC?.dispose();
    nextChewie?.dispose();
    super.dispose();
  }

  // -------------------------------
  // 🔥 Load only current + next asset
  // -------------------------------
  Future<void> preloadCurrentAndNext() async {
    final current = widget.assets[index];
    final next = widget.assets[(index + 1) % widget.assets.length];

    // Load CURRENT ---
    await loadAsset(current, isCurrent: true);

    // Preload NEXT (no autoplay)
    if (next != current) {
      await loadAsset(next, isCurrent: false);
    }

    setState(() => ready = true);
    await startImageOrVideoTimer();
  }

  // -------------------------------
  // Load single asset (image or video)
  // -------------------------------
  Future<void> loadAsset(String asset, {required bool isCurrent}) async {
    if (asset.endsWith('.mp4')) {
      final vc = VideoPlayerController.asset(asset);
      await vc.initialize();
      await vc.setLooping(false);
      await vc.setVolume(0);   // Mute audio playback completely


      final chewie = ChewieController(
        videoPlayerController: vc,
        autoPlay: false,
        showControls: false,
      );

      if (isCurrent) {
        await currentVC?.dispose();
        currentChewie?.dispose();
        currentVC = vc;
        currentChewie = chewie;

        vc.addListener(() {
          if (vc.value.position >= vc.value.duration) nextSlide();
        });
      } else {
        await nextVC?.dispose();
        nextChewie?.dispose();
        nextVC = vc;
        nextChewie = chewie;
      }
    }
    else {
      // Safe to call here (inside didChangeDependencies)
      await precacheImage(AssetImage(asset), context);
    }
  }

  // -------------------------------
  // Change track, make NEXT = CURRENT,
  // then preload a new NEXT
  // -------------------------------
  void nextSlide() async {
    imageTimer?.cancel();
    setState(() => index = (index + 1) % widget.assets.length);

    // shift cached video
    currentVC = nextVC;
    currentChewie = nextChewie;

    nextVC = null;
    nextChewie = null;

    await preloadCurrentAndNext();
  }

  Future<void> startImageOrVideoTimer() async {
    final asset = widget.assets[index];

    if (!asset.endsWith('.mp4')) {
      imageTimer = Timer(widget.imageDuration, nextSlide);
    } else {
      await currentVC?.seekTo(Duration.zero);
      await currentVC?.play();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!ready) return const Center(child: CircularProgressIndicator());

    final asset = widget.assets[index];
    return asset.endsWith('.mp4')
        ? Chewie(controller: currentChewie!)
        : Image.asset(asset, fit: BoxFit.fill,alignment: Alignment.center, height: double.infinity, width: double.infinity);
  }
}

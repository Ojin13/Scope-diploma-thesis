import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:lottie/lottie.dart';

// Wraps the lottie package and handles both .json and .lottie (zipped) assets.
// Loops by default. Pass repeat = false for a single play.
class AppLottieAnimation extends StatelessWidget {
  const AppLottieAnimation({
    required this.assetPath,
    super.key,
    this.repeat = true,
    this.width,
    this.height,
    this.fit = BoxFit.contain,
  });

  final String assetPath;
  final bool repeat;
  final double? width;
  final double? height;
  final BoxFit fit;

  bool get _isDotLottie => assetPath.toLowerCase().endsWith('.lottie');

  @override
  Widget build(BuildContext context) {
    if (_isDotLottie) {
      return FutureBuilder<LottieComposition>(
        future: _loadDotLottie(assetPath),
        builder: (context, snapshot) {
          final composition = snapshot.data;
          if (composition == null) {
            return SizedBox(width: width, height: height);
          }
          return Lottie(
            composition: composition,
            width: width,
            height: height,
            fit: fit,
            repeat: repeat,
          );
        },
      );
    }

    return Lottie.asset(
      assetPath,
      width: width,
      height: height,
      fit: fit,
      repeat: repeat,
      imageProviderFactory: _embeddedImageProviderFactory,
    );
  }

  // Handles embedded base64 data-URI images inside a Lottie JSON. The lottie
  // package puts the raw p field on fileName, so when an animation embeds
  // its bitmaps we return a MemoryImage from the data URI. A null return
  // lets the package fall back to normal asset loading.
  static ImageProvider? _embeddedImageProviderFactory(LottieImageAsset asset) {
    final source = asset.fileName;
    if (!source.startsWith('data:')) return null;
    final data = Uri.parse(source).data;
    if (data == null) return null;
    return MemoryImage(data.contentAsBytes());
  }

  // Loads a .lottie archive and picks the real animation JSON. The package
  // default decodeZip grabs manifest.json first and ends up with zero frames,
  // so we point it at an animations/ entry instead.
  static Future<LottieComposition> _loadDotLottie(String assetPath) async {
    final byteData = await rootBundle.load(assetPath);
    final composition = await LottieComposition.decodeZip(
      byteData.buffer.asUint8List(),
      filePicker: (files) => files.firstWhere(
        (file) =>
            file.name.startsWith('animations/') && file.name.endsWith('.json'),
        orElse: () => files.firstWhere((file) => file.name.endsWith('.json')),
      ),
    );
    if (composition == null) {
      throw StateError('Failed to decode dotLottie asset: $assetPath');
    }
    return composition;
  }
}

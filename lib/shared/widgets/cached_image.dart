import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

/// The type of image, which determines fallback behavior.
enum ImageType {
  /// Movie poster / thumbnail.
  poster,

  /// Movie backdrop / banner.
  backdrop,

  /// Actor / crew profile photo.
  profile,

  /// Small thumbnail for lists.
  small,

  /// Original resolution.
  original,
}

/// A wrapper around [CachedNetworkImage] for OPhim image URLs.
///
/// OPhim returns full or relative image URLs. If the [path] starts with
/// "http", it is used directly. Otherwise [cdnBaseUrl] is prepended.
class CachedImage extends StatelessWidget {
  const CachedImage({
    super.key,
    required this.path,
    this.imageType = ImageType.poster,
    this.cdnBaseUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.placeholder,
    this.errorWidget,
  });

  /// The image path/URL. Can be a full URL or relative path.
  final String? path;

  /// Determines display behavior.
  final ImageType imageType;

  /// CDN base URL from the API response (APP_DOMAIN_CDN_IMAGE).
  final String? cdnBaseUrl;

  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final Widget? placeholder;
  final Widget? errorWidget;

  /// Builds the full image URL from a path.
  static String buildImageUrl(String path, {String? cdnBaseUrl}) {
    if (path.startsWith('http')) return path;
    final base = cdnBaseUrl ?? 'https://img.ophim.live';
    return '$base/uploads/movies/$path';
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    Widget content;

    if (path == null || path!.isEmpty) {
      content = _buildError(isDark);
    } else {
      final url = buildImageUrl(path!, cdnBaseUrl: cdnBaseUrl);

      content = CachedNetworkImage(
        imageUrl: url,
        width: width,
        height: height,
        fit: fit,
        placeholder: (_, __) => placeholder ?? _buildShimmer(isDark),
        errorWidget: (_, __, ___) => errorWidget ?? _buildError(isDark),
      );
    }

    if (borderRadius != null) {
      return ClipRRect(
        borderRadius: borderRadius!,
        child: content,
      );
    }

    return content;
  }

  Widget _buildShimmer(bool isDark) {
    return Shimmer.fromColors(
      baseColor: isDark ? const Color(0xFF1C1C2E) : Colors.grey.shade300,
      highlightColor:
          isDark ? const Color(0xFF2A2A3E) : Colors.grey.shade100,
      child: Container(
        width: width,
        height: height,
        color: isDark ? const Color(0xFF1C1C2E) : Colors.grey.shade300,
      ),
    );
  }

  Widget _buildError(bool isDark) {
    return Container(
      width: width,
      height: height,
      color: isDark ? const Color(0xFF1C1C2E) : Colors.grey.shade200,
      child: Center(
        child: Icon(
          Icons.broken_image_outlined,
          color: isDark ? Colors.white24 : Colors.black26,
          size: 32,
        ),
      ),
    );
  }
}

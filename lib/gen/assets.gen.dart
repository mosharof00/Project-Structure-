// dart format width=80

/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: deprecated_member_use,directives_ordering,implicit_dynamic_list_literal,unnecessary_import

import 'package:flutter/widgets.dart';

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/back_arrow_icon.svg
  String get backArrowIcon => 'assets/icons/back_arrow_icon.svg';

  /// File path: assets/icons/cart_fill_icon.svg
  String get cartFillIcon => 'assets/icons/cart_fill_icon.svg';

  /// File path: assets/icons/cross_icon.svg
  String get crossIcon => 'assets/icons/cross_icon.svg';

  /// File path: assets/icons/empty_notification.svg
  String get emptyNotification => 'assets/icons/empty_notification.svg';

  /// File path: assets/icons/home_fill_icon.svg
  String get homeFillIcon => 'assets/icons/home_fill_icon.svg';

  /// File path: assets/icons/home_icon.svg
  String get homeIcon => 'assets/icons/home_icon.svg';

  /// File path: assets/icons/location_icon.svg
  String get locationIcon => 'assets/icons/location_icon.svg';

  /// File path: assets/icons/messageFill_icon.svg
  String get messageFillIcon => 'assets/icons/messageFill_icon.svg';

  /// File path: assets/icons/notifications_icon.svg
  String get notificationsIcon => 'assets/icons/notifications_icon.svg';

  /// File path: assets/icons/order_fill_icon.svg
  String get orderFillIcon => 'assets/icons/order_fill_icon.svg';

  /// File path: assets/icons/person_fill_icon.svg
  String get personFillIcon => 'assets/icons/person_fill_icon.svg';

  /// File path: assets/icons/search_icon.svg
  String get searchIcon => 'assets/icons/search_icon.svg';

  /// File path: assets/icons/setting_icon.svg
  String get settingIcon => 'assets/icons/setting_icon.svg';

  /// File path: assets/icons/user_outline_icon.svg
  String get userOutlineIcon => 'assets/icons/user_outline_icon.svg';

  /// File path: assets/icons/vouchers_icon.svg
  String get vouchersIcon => 'assets/icons/vouchers_icon.svg';

  /// List of all assets
  List<String> get values => [
    backArrowIcon,
    cartFillIcon,
    crossIcon,
    emptyNotification,
    homeFillIcon,
    homeIcon,
    locationIcon,
    messageFillIcon,
    notificationsIcon,
    orderFillIcon,
    personFillIcon,
    searchIcon,
    settingIcon,
    userOutlineIcon,
    vouchersIcon,
  ];
}

class $AssetsImagesGen {
  const $AssetsImagesGen();

  /// File path: assets/images/default_profile_image.jpeg
  AssetGenImage get defaultProfileImage =>
      const AssetGenImage('assets/images/default_profile_image.jpeg');

  /// File path: assets/images/placeholder_image.jpg
  AssetGenImage get placeholderImage =>
      const AssetGenImage('assets/images/placeholder_image.jpg');

  /// List of all assets
  List<AssetGenImage> get values => [defaultProfileImage, placeholderImage];
}

class $AssetsLogosGen {
  const $AssetsLogosGen();

  /// File path: assets/logos/app_icon.png
  AssetGenImage get appIcon => const AssetGenImage('assets/logos/app_icon.png');

  /// File path: assets/logos/app_logo.jpg
  AssetGenImage get appLogo => const AssetGenImage('assets/logos/app_logo.jpg');

  /// List of all assets
  List<AssetGenImage> get values => [appIcon, appLogo];
}

class Assets {
  const Assets._();

  static const $AssetsIconsGen icons = $AssetsIconsGen();
  static const $AssetsImagesGen images = $AssetsImagesGen();
  static const $AssetsLogosGen logos = $AssetsLogosGen();
}

class AssetGenImage {
  const AssetGenImage(
    this._assetName, {
    this.size,
    this.flavors = const {},
    this.animation,
  });

  final String _assetName;

  final Size? size;
  final Set<String> flavors;
  final AssetGenImageAnimation? animation;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}

class AssetGenImageAnimation {
  const AssetGenImageAnimation({
    required this.isAnimation,
    required this.duration,
    required this.frames,
  });

  final bool isAnimation;
  final Duration duration;
  final int frames;
}

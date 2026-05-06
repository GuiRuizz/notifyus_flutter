import 'package:flutter/foundation.dart';

String getPlatformName() {
  if (kIsWeb) return "web";

  switch (defaultTargetPlatform) {
    case TargetPlatform.android:
      return "android";

    case TargetPlatform.iOS:
      return "ios";

    case TargetPlatform.macOS:
      return "macos";

    case TargetPlatform.windows:
      return "windows";

    case TargetPlatform.linux:
      return "linux";

    default:
      return "unknown";
  }
}

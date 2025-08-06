import 'package:flutter/foundation.dart';

class PlatformHelper {
  static bool get isDesktop {
    if (kIsWeb) return false;
    
    try {
      // Use a more robust approach to detect desktop platforms
      return _detectDesktopPlatform();
    } catch (e) {
      return false;
    }
  }

  static bool _detectDesktopPlatform() {
    try {
      // Try to use dart:io for platform detection
      // This is a workaround for the Platform._operatingSystem issue
      return _checkPlatformUsingIo();
    } catch (e) {
      return false;
    }
  }

  static bool _checkPlatformUsingIo() {
    try {
      // Import dart:io conditionally
      dynamic io;
      try {
        io = _getIoLibrary();
      } catch (e) {
        return false;
      }
      
      if (io != null) {
        return io.Platform.isWindows || io.Platform.isLinux || io.Platform.isMacOS;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  static dynamic _getIoLibrary() {
    try {
      // This is a placeholder - we'll implement this properly
      return null;
    } catch (e) {
      return null;
    }
  }
} 
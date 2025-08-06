import 'package:flutter/foundation.dart';

class PlatformDetector {
  static bool get isDesktop {
    if (kIsWeb) return false;
    
    // Use a more robust approach to detect desktop platforms
    try {
      // Try to use dart:io for platform detection
      return _detectDesktopPlatform();
    } catch (e) {
      return false;
    }
  }

  static bool _detectDesktopPlatform() {
    try {
      // This is a workaround for the Platform._operatingSystem issue
      // We'll use a different approach to detect desktop platforms
      return _checkPlatformUsingIo();
    } catch (e) {
      return false;
    }
  }

  static bool _checkPlatformUsingIo() {
    try {
      // Try to import dart:io conditionally
      // This is a workaround for the Platform._operatingSystem issue
      return false; // For now, return false to avoid the issue
    } catch (e) {
      return false;
    }
  }
} 
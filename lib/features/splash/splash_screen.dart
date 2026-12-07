import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../core/constants/app_colors.dart';

/// How long the splash stays up even when startup is instant. The logo
/// animation below runs for 800ms, so it finishes inside this window and the
/// vendor is never waiting on it.
const Duration kSplashMinimumDuration = Duration(seconds: 1);

/// Ceiling on the startup work. Opening the preference store takes
/// milliseconds; if the platform channel ever hangs, the splash stops waiting
/// after this rather than trapping the vendor on it forever.
const Duration kSplashStartupTimeout = Duration(seconds: 5);

/// The real work a cold start has to finish before the first screen: opening
/// the preference store that the theme mode and the store profile are read
/// from. Everything else (products, orders, sales, notifications) is in-memory
/// mock data and auth is not persisted, so nothing else holds the app up.
Future<void> growboxStartupWork() async {
  await SharedPreferences.getInstance();
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    this.startup = growboxStartupWork,
    this.minimumDuration = kSplashMinimumDuration,
  });

  /// Real startup work. The splash leaves once this has finished AND
  /// [minimumDuration] has elapsed — whichever is later.
  final Future<void> Function() startup;

  /// Shortest time the splash is shown, so the logo animation is not cut off
  /// mid-flight on a fast start.
  final Duration minimumDuration;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _scaleAnimation = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );

    _controller.forward();

    _leaveWhenReady();
  }

  /// Leaves for the login screen once the minimum display time is up and the
  /// startup work has finished — never before, and never on a fixed wait that
  /// ignores how long the work actually took. Runs once, from [initState];
  /// `mounted` covers the case where the splash is gone before it resolves.
  Future<void> _leaveWhenReady() async {
    await Future.wait<void>([
      Future<void>.delayed(widget.minimumDuration),
      _runStartup(),
    ]);
    if (!mounted) return;
    context.go('/login');
  }

  /// Startup work must never trap the vendor on the splash: a failure is
  /// logged and a future that never completes is abandoned at
  /// [kSplashStartupTimeout], so the app always reaches the login screen.
  Future<void> _runStartup() async {
    try {
      await widget.startup().timeout(kSplashStartupTimeout);
    } catch (e) {
      debugPrint('Startup work failed: $e');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // The splash follows the theme, so it hands over from the HTML loading
    // screen (which follows prefers-color-scheme) without changing colour:
    // brand green in light, the dark background in dark. Painting the Scaffold
    // the same colour matters because the fade below starts at opacity 0 —
    // otherwise the first frame shows the Scaffold's own background (near
    // white in light mode) before the green fades in.
    final background =
        Theme.of(context).brightness == Brightness.dark
            ? AppColors.darkBackground
            : AppColors.primary;
    return Scaffold(
      backgroundColor: background,
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: ScaleTransition(
          scale: _scaleAnimation,
          child: Container(
            width: double.infinity,
            height: double.infinity,
            color: background,
            child: const Center(
              child: Padding(
                padding: EdgeInsets.all(48),
                child: Image(
                  image: AssetImage('assets/images/growbox_logo.png'),
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

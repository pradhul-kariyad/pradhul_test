import 'dart:async';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:total_xtest/core/utils/network_checker.dart';

class ConnectivityBanner extends StatefulWidget {
  const ConnectivityBanner({super.key, required this.child});

  final Widget child;

  @override
  State<ConnectivityBanner> createState() => _ConnectivityBannerState();
}

class _ConnectivityBannerState extends State<ConnectivityBanner> {
  Timer? _pollTimer;
  Timer? _hideBackOnlineTimer;
  bool _isOnline = true;
  bool _showBackOnline = false;

  @override
  void initState() {
    super.initState();
    _checkConnectivity();
    _pollTimer = Timer.periodic(
      const Duration(seconds: 4),
      (_) => _checkConnectivity(),
    );
  }

  @override
  void dispose() {
    _pollTimer?.cancel();
    _hideBackOnlineTimer?.cancel();
    super.dispose();
  }

  Future<void> _checkConnectivity() async {
    final online = await hasInternetConnection();
    if (!mounted) return;
    if (online == _isOnline) return;

    _hideBackOnlineTimer?.cancel();
    if (!online) {
      setState(() {
        _isOnline = false;
        _showBackOnline = false;
      });
    } else {
      setState(() {
        _isOnline = true;
        _showBackOnline = true;
      });
      _hideBackOnlineTimer = Timer(const Duration(milliseconds: 2500), () {
        if (mounted) {
          setState(() => _showBackOnline = false);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final showBanner = !_isOnline || _showBackOnline;
    final bottomPadding = MediaQuery.paddingOf(context).bottom;

    return Stack(
      children: [
        widget.child,
        Positioned(
          left: 16.w,
          right: 16.w,
          bottom: bottomPadding + 14.h,
          child: IgnorePointer(
            ignoring: !showBanner,
            child: AnimatedSlide(
              offset: showBanner ? Offset.zero : const Offset(0, 1.5),
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              child: AnimatedOpacity(
                opacity: showBanner ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 200),
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 10.h,
                    ),
                    decoration: BoxDecoration(
                      color: _isOnline
                          ? const Color(0xFF1B8E3E)
                          : const Color(0xFF1F242D),
                      borderRadius: BorderRadius.circular(10.r),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.18),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _isOnline
                              ? Icons.wifi_rounded
                              : Icons.wifi_off_rounded,
                          size: 16.sp,
                          color: Colors.white,
                        ),
                        SizedBox(width: 8.w),
                        Flexible(
                          child: Text(
                            _isOnline
                                ? 'Back online'
                                : "You're offline. Please connect to the internet.",
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              fontWeight: FontWeight.w500,
                              fontSize: 12.sp,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

import 'dart:async';
import 'dart:math' show min;

import 'package:flutter/material.dart';

/// Shows a floating toast that slides up from the bottom with a fade.
/// Long messages wrap with comfortable padding; display time scales with length.
void showElegantToast(BuildContext context, String message) {
  final overlay = Overlay.maybeOf(context);
  if (overlay == null) {
    final dir = _textDirectionForMessage(message);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Directionality(
          textDirection: dir,
          child: Text(message, textAlign: TextAlign.start),
        ),
      ),
    );
    return;
  }

  late OverlayEntry entry;
  entry = OverlayEntry(
    builder: (ctx) => _ElegantToastLayer(
      message: message,
      onDismiss: () {
        entry.remove();
      },
    ),
  );
  overlay.insert(entry);
}

/// First strong character decides direction so Arabic reads RTL even when the app is LTR.
TextDirection _textDirectionForMessage(String message) {
  for (final rune in message.runes) {
    if (_isStrongRtl(rune)) return TextDirection.rtl;
    if (_isStrongLtr(rune)) return TextDirection.ltr;
  }
  return TextDirection.ltr;
}

bool _isStrongRtl(int rune) {
  if (rune >= 0x590 && rune <= 0x5FF) return true; // Hebrew
  if (rune >= 0x600 && rune <= 0x6FF) return true; // Arabic
  if (rune >= 0x750 && rune <= 0x77F) return true; // Arabic supplement
  if (rune >= 0x8A0 && rune <= 0x8FF) return true; // Arabic ext. A
  if (rune >= 0xFB50 && rune <= 0xFDFF) return true; // Arabic presentation
  if (rune >= 0xFE70 && rune <= 0xFEFF) return true; // Arabic presentation B
  return false;
}

bool _isStrongLtr(int rune) {
  if (rune >= 0x41 && rune <= 0x5A) return true;
  if (rune >= 0x61 && rune <= 0x7A) return true;
  if (rune >= 0xC0 && rune <= 0x24F) return true; // Latin extended
  if (rune >= 0x1E00 && rune <= 0x2CFF) return true; // Latin / Greek extended
  return false;
}

Duration _readDurationForMessage(String message) {
  final len = message.length;
  const base = Duration(milliseconds: 2600);
  if (len <= 72) return base;
  final extra = ((len - 72) * 22).clamp(0, 4500);
  return base + Duration(milliseconds: extra);
}

class _ElegantToastLayer extends StatefulWidget {
  const _ElegantToastLayer({
    required this.message,
    required this.onDismiss,
  });

  final String message;
  final VoidCallback onDismiss;

  @override
  State<_ElegantToastLayer> createState() => _ElegantToastLayerState();
}

class _ElegantToastLayerState extends State<_ElegantToastLayer>
    with SingleTickerProviderStateMixin {
  static const _enterMs = 420;
  static const _exitMs = 320;

  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;
  Timer? _hideTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: _enterMs),
      reverseDuration: const Duration(milliseconds: _exitMs),
      vsync: this,
    );
    _fade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      ),
    );
    _slide = Tween<Offset>(
      begin: const Offset(0, 1.12),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      ),
    );

    _controller.forward().then((_) {
      if (!mounted) return;
      _hideTimer = Timer(_readDurationForMessage(widget.message), () async {
        if (!mounted) return;
        await _controller.reverse();
        if (mounted) widget.onDismiss();
      });
    });
  }

  @override
  void dispose() {
    _hideTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  Future<void> _dismissEarly() async {
    _hideTimer?.cancel();
    _hideTimer = null;
    if (_controller.status == AnimationStatus.dismissed) {
      widget.onDismiss();
      return;
    }
    await _controller.reverse();
    if (mounted) widget.onDismiss();
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final maxW = min(520.0, mq.size.width - 32);
    const accent = Color(0xffdc171c);
    final contentDir = _textDirectionForMessage(widget.message);

    return Material(
      type: MaterialType.transparency,
      child: Stack(
        children: [
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: _dismissEarly,
              child: const SizedBox.expand(),
            ),
          ),
          SafeArea(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: EdgeInsets.fromLTRB(16, 0, 16, 20 + mq.padding.bottom),
                child: SlideTransition(
                  position: _slide,
                  child: FadeTransition(
                    opacity: _fade,
                    child: GestureDetector(
                      onTap: () {},
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: maxW),
                        child: Directionality(
                          textDirection: contentDir,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: accent,
                              borderRadius: BorderRadius.circular(18),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.22),
                                  blurRadius: 28,
                                  offset: const Offset(0, 12),
                                ),
                                BoxShadow(
                                  color: accent.withValues(alpha: 0.35),
                                  blurRadius: 0,
                                  offset: const Offset(0, 1),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(18),
                              child: Stack(
                                children: [
                                  PositionedDirectional(
                                    start: 0,
                                    top: 0,
                                    bottom: 0,
                                    width: 4,
                                    child: DecoratedBox(
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.topCenter,
                                          end: Alignment.bottomCenter,
                                          colors: [
                                            Colors.white.withValues(alpha: 0.45),
                                            Colors.white.withValues(alpha: 0.12),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsetsDirectional.only(
                                      start: 18,
                                      end: 18,
                                      top: 14,
                                      bottom: 14,
                                    ),
                                    child: Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(top: 2),
                                          child: Icon(
                                            Icons.info_outline_rounded,
                                            color: Colors.white.withValues(
                                              alpha: 0.95,
                                            ),
                                            size: 22,
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Text(
                                            widget.message,
                                            textAlign: TextAlign.start,
                                            softWrap: true,
                                            style: TextStyle(
                                              color: Colors.white.withValues(
                                                alpha: 0.98,
                                              ),
                                              fontSize: 15,
                                              height: 1.45,
                                              fontWeight: FontWeight.w500,
                                              letterSpacing: 0.15,
                                            ),
                                          ),
                                        ),
                                      ],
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
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

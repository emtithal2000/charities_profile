import 'dart:ui' show ImageFilter;

import 'package:charities_profile/provider/sign_provider.dart';
import 'package:charities_profile/widgets/glass_login_shared.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Gallery page: five **white-card** shells with buttons to switch.
class GlassLoginDesignsPage extends StatefulWidget {
  const GlassLoginDesignsPage({super.key});

  @override
  State<GlassLoginDesignsPage> createState() => _GlassLoginDesignsPageState();
}

class _GlassLoginDesignsPageState extends State<GlassLoginDesignsPage> {
  int _designIndex = 0;

  static const _accent = kGlassAccent;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<SignProvider>(
        builder: (context, signProvider, _) {
          return Stack(
            fit: StackFit.expand,
            children: [
              Positioned.fill(
                child: Image.asset('assets/images/b1.png', fit: BoxFit.cover),
              ),
              Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(20, 48, 20, 120),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 400),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 320),
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeInCubic,
                      child: KeyedSubtree(
                        key: ValueKey<int>(_designIndex),
                        child: _designForIndex(_designIndex, signProvider),
                      ),
                    ),
                  ),
                ),
              ),
              SafeArea(
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 16,
                    ),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      alignment: WrapAlignment.center,
                      children: List.generate(5, (i) {
                        final selected = _designIndex == i;
                        return FilledButton.tonal(
                          onPressed: () => setState(() => _designIndex = i),
                          style: FilledButton.styleFrom(
                            backgroundColor: selected
                                ? _accent.withValues(alpha: 0.35)
                                : null,
                            foregroundColor: selected ? _accent : null,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 10,
                            ),
                          ),
                          child: Text(
                            '${i + 1}',
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _designForIndex(int i, SignProvider signProvider) {
    switch (i) {
      case 0:
        return _GlassDesignClassic(accent: _accent, signProvider: signProvider);
      case 1:
        return _GlassDesignCrispBorder(
          accent: _accent,
          signProvider: signProvider,
        );
      case 2:
        return _GlassDesignElevated(
          accent: _accent,
          signProvider: signProvider,
        );
      case 3:
        return WarmWhiteLoginCard(signProvider: signProvider);
      case 4:
        return _GlassDesignGradientWhite(signProvider: signProvider);
      default:
        return _GlassDesignClassic(accent: _accent, signProvider: signProvider);
    }
  }
}

// ——— Design 1: Classic ———

class _GlassDesignClassic extends StatelessWidget {
  const _GlassDesignClassic({required this.accent, required this.signProvider});

  final Color accent;
  final SignProvider signProvider;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(26),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Column(
          children: [
            Material(
              color: Colors.white,
              elevation: kGlassCardElevation,
              surfaceTintColor: Colors.transparent,
              shadowColor: Colors.black.withValues(alpha: 0.12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(26),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 26,
                  vertical: 32,
                ),
                child: GlassLoginForm(
                  accent: accent,
                  signProvider: signProvider,
                  style: kWhiteCardFieldStyle,
                  titleColor: accent,
                  footerColor: const Color(0xFF6B7A78),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ——— Design 2: Crisp border ———

class _GlassDesignCrispBorder extends StatelessWidget {
  const _GlassDesignCrispBorder({
    required this.accent,
    required this.signProvider,
  });

  final Color accent;
  final SignProvider signProvider;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(26),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Material(
          color: Colors.white,
          elevation: kGlassCardElevation,
          surfaceTintColor: Colors.transparent,
          shadowColor: Colors.black.withValues(alpha: 0.12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(26),
            side: const BorderSide(color: Color(0xFFE5E8E6), width: 1),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 32),
            child: GlassLoginForm(
              accent: accent,
              signProvider: signProvider,
              style: kWhiteCardFieldStyle,
              titleColor: accent,
              footerColor: const Color(0xFF6B7A78),
            ),
          ),
        ),
      ),
    );
  }
}

// ——— Design 3: Elevated ———

class _GlassDesignElevated extends StatelessWidget {
  const _GlassDesignElevated({
    required this.accent,
    required this.signProvider,
  });

  final Color accent;
  final SignProvider signProvider;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Material(
          color: Colors.white,
          elevation: kGlassCardElevation,
          surfaceTintColor: Colors.transparent,
          shadowColor: Colors.black.withValues(alpha: 0.12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 32),
            child: GlassLoginForm(
              accent: accent,
              signProvider: signProvider,
              style: kWhiteCardFieldStyle,
              titleColor: accent,
              footerColor: const Color(0xFF6B7A78),
            ),
          ),
        ),
      ),
    );
  }
}

// ——— Design 5: Plain white ———

class _GlassDesignGradientWhite extends StatelessWidget {
  const _GlassDesignGradientWhite({required this.signProvider});

  final SignProvider signProvider;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Material(
          color: Colors.white,
          elevation: kGlassCardElevation,
          surfaceTintColor: Colors.transparent,
          shadowColor: Colors.black.withValues(alpha: 0.12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 32),
            child: GlassLoginForm(
              accent: kGlassAccent,
              signProvider: signProvider,
              style: kWhiteCardFieldStyle,
              titleColor: kGlassAccent,
              footerColor: const Color(0xFF6B7A78),
            ),
          ),
        ),
      ),
    );
  }
}

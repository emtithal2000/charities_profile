import 'dart:ui' show ImageFilter;

import 'package:charities_profile/provider/sign_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';

/// Brand teal for glass login UIs.
const Color kGlassAccent = Color(0xff519186);

/// Rounded rectangle fields (not pill).
const double kGlassFieldRadius = 14;

/// Simple shadow around login cards (Material elevation, no M3 surface tint).
const double kGlassCardElevation = 4;

// ——— Field styling ———

class GlassFieldStyle {
  const GlassFieldStyle({
    required this.labelColor,
    required this.fillColor,
    required this.iconColor,
    required this.textColor,
    required this.borderColor,
    required this.focusedBorderColor,
  });

  final Color labelColor;
  final Color fillColor;
  final Color iconColor;
  final Color textColor;
  final Color borderColor;
  final Color focusedBorderColor;

  InputDecoration decoration(
    BuildContext context,
    String label,
    IconData icon,
    bool isPassword, {
    SignProvider? signProvider,
  }) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(kGlassFieldRadius),
      borderSide: BorderSide(color: borderColor, width: 1),
    );
    return InputDecoration(
      labelText: label,
      floatingLabelBehavior: FloatingLabelBehavior.auto,
      labelStyle: TextStyle(
        color: labelColor,
        fontWeight: FontWeight.w600,
        fontSize: 14,
      ),
      floatingLabelStyle: TextStyle(
        color: focusedBorderColor,
        fontWeight: FontWeight.w600,
        fontSize: 13,
      ),
      prefixIcon: Icon(icon, size: 22, color: iconColor),
      suffixIcon: (signProvider != null && !signProvider.passwordIsEmpty)
          ? IconButton(
              onPressed: signProvider.togglePasswordVisibility,
              icon: Icon(
                signProvider.passwordVisible
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                size: 22,
              ),
              style: IconButton.styleFrom(foregroundColor: iconColor),
            )
          : null,
      filled: true,
      fillColor: fillColor,
      border: border,
      enabledBorder: border,
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(kGlassFieldRadius),
        borderSide: BorderSide(color: focusedBorderColor, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
    );
  }
}

/// Default field style for white / light cards (designs 1–3 & 5).
const GlassFieldStyle kWhiteCardFieldStyle = GlassFieldStyle(
  labelColor: Color(0xFF6B7A78),
  fillColor: Color(0xFFF8FAF9),
  iconColor: Color(0xFF6B7A78),
  textColor: Color(0xFF1E2E2A),
  borderColor: Color(0xFFE0E5E3),
  focusedBorderColor: kGlassAccent,
);

/// Design 4: pure white input fills on warm card.
const GlassFieldStyle kWarmCardWhiteFieldsStyle = GlassFieldStyle(
  labelColor: Color(0xFF6B7A78),
  fillColor: Color(0xFFFFFFFF),
  iconColor: Color(0xFF6B7A78),
  textColor: Color(0xFF1E2E2A),
  borderColor: Color(0xFFE0E5E3),
  focusedBorderColor: kGlassAccent,
);

/// Shared login form (Lottie, fields, button, footer).
class GlassLoginForm extends StatelessWidget {
  const GlassLoginForm({
    super.key,
    required this.accent,
    required this.signProvider,
    required this.style,
    required this.titleColor,
    required this.footerColor,
  });

  final Color accent;
  final SignProvider signProvider;
  final GlassFieldStyle style;
  final Color titleColor;
  final Color footerColor;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 100,
            child: Lottie.asset(
              'assets/lottie/Login (1).json',
              fit: BoxFit.contain,
            ),
          ),
          SizedBox(
            height: 40,
            child: Lottie.asset(
              'assets/lottie/welcome.json',
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'صفحة تسجيل الدخول',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              color: titleColor,
              fontWeight: FontWeight.w600,
              fontSize: 25,
              fontFamily: GoogleFonts.harmattan().fontFamily,
            ),
          ),
          const SizedBox(height: 28),
          TextFormField(
            controller: signProvider.userName,
            autofillHints: const [AutofillHints.username],
            style: TextStyle(
              color: style.textColor,
              fontSize: 15,
              fontWeight: FontWeight.w500,
              height: 1.35,
            ),
            decoration: style.decoration(
              context,
              'اسم المستخدم',
              Icons.person_2_outlined,
              false,
            ),
          ),
          const SizedBox(height: 22),
          TextFormField(
            controller: signProvider.password,
            autofillHints: const [AutofillHints.password],
            obscureText: !signProvider.passwordVisible,
            onChanged: (value) {
              signProvider.togglePasswordIsEmpty(value.trim().isEmpty);
            },
            style: TextStyle(
              color: style.textColor,
              fontSize: 15,
              fontWeight: FontWeight.w500,
              height: 1.35,
            ),
            decoration: style.decoration(
              context,
              'كلمة المرور',
              Icons.lock_outline_sharp,
              true,
              signProvider: signProvider,
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () => signProvider.handleLogin(context),
              style: FilledButton.styleFrom(
                backgroundColor: accent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
              child: const Text(
                'تسجيل الدخول',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Divider(color: footerColor.withValues(alpha: 0.5), height: 32),
          const SizedBox(height: 9),
          Text(
            'جميع الحقوق محفوظة 2026-2020',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: footerColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

/// Gallery design 4 + [LoginScreen] card: warm surface, white hairline, white input fills.
class WarmWhiteLoginCard extends StatelessWidget {
  const WarmWhiteLoginCard({super.key, required this.signProvider});

  final SignProvider signProvider;

  static const Color _warm = Color(0xFFF7FAF9);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(26),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Material(
          color: _warm,
          elevation: kGlassCardElevation,
          surfaceTintColor: Colors.transparent,
          shadowColor: Colors.black.withValues(alpha: 0.12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(26),
            side: const BorderSide(color: Colors.white, width: 1.5),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 32),
            child: GlassLoginForm(
              accent: kGlassAccent,
              signProvider: signProvider,
              style: kWarmCardWhiteFieldsStyle,
              titleColor: kGlassAccent,
              footerColor: const Color(0xFF6B7A78),
            ),
          ),
        ),
      ),
    );
  }
}

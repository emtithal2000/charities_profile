import 'package:charities_profile/provider/sign_provider.dart';
import 'package:charities_profile/widgets/glass_login_shared.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<SignProvider>(
      builder: (context, signProvider, child) {
        return Scaffold(
          body: Stack(
            fit: StackFit.expand,
            children: [
              Positioned.fill(
                child: Image.asset('assets/images/b1.png', fit: BoxFit.cover),
              ),

              Row(
                crossAxisAlignment: CrossAxisAlignment.center,

                children: [
                  Image.asset(
                    'assets/images/000.png',
                    height: 600,
                    fit: BoxFit.cover,
                  ),
                  SizedBox(width: 50),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      Image.asset(
                        'assets/images/logo (1).png',
                        height: 200,
                        color: Color(0xff519186),
                        fit: BoxFit.contain,
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Aonk",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 30,
                          color: Colors.black,
                          fontFamily: GoogleFonts.harmattan().fontFamily,
                        ),
                      ),
                      Text(
                        "نحول ما لا تحتاجه إلى خير",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 30,
                          color: const Color(0xff519186),
                          fontFamily: GoogleFonts.harmattan().fontFamily,
                        ),
                      ),
                    ],
                  ),
                  Spacer(),
                  SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 28,
                    ),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 400),
                      child: WarmWhiteLoginCard(signProvider: signProvider),
                    ),
                  ),
                  SizedBox(width: 200),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

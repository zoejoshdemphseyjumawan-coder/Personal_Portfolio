import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ProfileSection extends StatelessWidget {
  const ProfileSection({super.key});

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final titleColor = isDark
        ? const Color.fromARGB(255, 133, 176, 224)
        : Colors.white;
    final descColor = isDark
        ? Colors.orange.shade100
        : const Color(0xFFFFFFFF).withOpacity(0.95);
    return SizedBox(
      height: 520,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('lib/assets/loloyskie.jpg', fit: BoxFit.cover),

          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 200,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black.withOpacity(0.9)],
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(top: 200),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'Zoe Josh Demphsey P. Jumawan',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: titleColor,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 0),
                Container(
                  width: 60,
                  height: 3,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isDark
                          ? [
                              const Color.fromARGB(255, 159, 220, 138),
                              const Color.fromARGB(255, 125, 72, 182),
                            ]
                          : [
                              const Color.fromARGB(255, 159, 220, 138),
                              const Color.fromARGB(255, 125, 72, 182),
                            ],
                    ),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: isDark
                          ? [
                              const Color.fromARGB(255, 159, 220, 138),
                              const Color.fromARGB(255, 128, 72, 182),
                            ]
                          : [
                              const Color.fromARGB(255, 186, 59, 154),
                              const Color.fromARGB(255, 65, 44, 68),
                            ],
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'BSIT - 3rd Year • Section A',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isDark
                          ? const Color.fromARGB(255, 0, 0, 0)
                          : Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: Text(
                    'Every Project is a chance to grow',
                    style: TextStyle(
                      fontSize: 15,
                      fontStyle: FontStyle.italic,
                      color: descColor,
                      height: 1.5,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SocialIconButton(
                      assetPath: 'lib/assets/tiktok.jpg',
                      url:
                          'https://www.tiktok.com/@justineeeeyyyy?_t=ZS-90GnA2SENNM&_r=1',
                      onPressed: _launchUrl,
                    ),
                    const SizedBox(width: 16),
                    SocialIconButton(
                      assetPath: 'lib/assets/pisbok2.jpg',
                      url: 'https://www.facebook.com/Zoeenng',
                      onPressed: _launchUrl,
                    ),
                    const SizedBox(width: 16),
                    SocialIconButton(
                      assetPath: 'lib/assets/inst.jpg',
                      url: 'https://www.instagram.com/joshuadabandittt/',
                      onPressed: _launchUrl,
                    ),
                  ],
                ),
                const SizedBox(height: 15),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SocialIconButton extends StatelessWidget {
  final String assetPath;
  final String url;
  final Future<void> Function(String) onPressed;

  const SocialIconButton({
    super.key,
    required this.assetPath,
    required this.url,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onPressed(url),
      borderRadius: BorderRadius.circular(30),
      child: Image.asset(assetPath, width: 40, height: 40, fit: BoxFit.contain),
    );
  }
}

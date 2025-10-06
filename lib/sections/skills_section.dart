import 'package:flutter/material.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            children: [
              Text(
                "Skills",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1,
                  color: isDark
                      ? const Color.fromARGB(255, 115, 224, 135)
                      : const Color.fromARGB(255, 125, 72, 182),
                  shadows: [
                    Shadow(
                      color: isDark
                          ? const Color.fromARGB(
                              255,
                              159,
                              220,
                              138,
                            ).withOpacity(0.3)
                          : const Color.fromARGB(
                              255,
                              125,
                              72,
                              182,
                            ).withOpacity(0.2),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 40),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 10),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: isDark
                      ? Colors.black.withOpacity(0.5)
                      : Colors.grey.withOpacity(0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildSkillCategory(context, 'Designs', [
                  [
                    'HTML5',
                    Icons.code,
                    const Color.fromARGB(255, 239, 175, 26),
                  ],
                  ['CSS3', Icons.style, const Color.fromARGB(255, 93, 98, 102)],
                  [
                    'JavaScript',
                    Icons.javascript,
                    const Color.fromARGB(255, 252, 189, 0),
                  ],
                ]),
                const SizedBox(height: 30),

                _buildSkillCategory(context, ' Languages', [
                  [
                    'C++',
                    Icons.memory,
                    const Color.fromARGB(255, 90, 143, 222),
                  ],
                  [
                    'Java',
                    Icons.coffee,
                    const Color.fromARGB(255, 255, 123, 0),
                  ],
                  [
                    'Python',
                    Icons.timeline,
                    const Color.fromARGB(255, 136, 41, 199),
                  ],
                ]),
                const SizedBox(height: 30),

                _buildSkillCategory(context, 'Networking', [
                  [
                    'Cisco',
                    Icons.router,
                    const Color.fromARGB(255, 18, 175, 68),
                  ],
                  [
                    'VS Code',
                    Icons.computer,
                    const Color.fromARGB(255, 126, 169, 245),
                  ],
                ]),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillCategory(
    BuildContext context,
    String title,
    List<List<dynamic>> skills,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: isDark
                  ? const Color.fromARGB(255, 159, 220, 138)
                  : const Color.fromARGB(255, 125, 72, 182),
            ),
          ),
          const SizedBox(height: 18),

          LayoutBuilder(
            builder: (context, constraints) {
              final crossAxisCount = 3;
              final spacing = 14.0;
              final itemWidth =
                  (constraints.maxWidth - spacing * (crossAxisCount - 1)) /
                  crossAxisCount;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: skills.map((skill) {
                  return SizedBox(
                    width: itemWidth,
                    child: _buildSkillCard(
                      skill[0],
                      skill[1],
                      skill[2],
                      isDark,
                    ),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSkillCard(
    String skill,
    IconData icon,
    Color color,
    bool isDark,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey.shade900 : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(10),

        boxShadow: [],

        border: Border.all(color: color.withOpacity(0.6), width: 1.5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Icon(icon, size: 22, color: color),
          const SizedBox(width: 8),
          Flexible(
            child: Text(
              skill,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : Colors.black,
              ),
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.left,
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // 🔹 Title (Underline removed)
          Column(
            children: [
              Text(
                'Projects',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: isDark
                      ? const Color.fromARGB(255, 159, 220, 138)
                      : const Color.fromARGB(255, 125, 72, 182),
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20), // Reduced spacing
          // 🌟 Projects Container (Minimized Padding)
          Container(
            // Reduced vertical padding from 8 to 4
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: isDark ? Colors.grey.shade900 : Colors.white,
              borderRadius: BorderRadius.circular(
                16,
              ), // Slightly smaller radius
              boxShadow: [
                BoxShadow(
                  color: isDark
                      ? Colors.black.withOpacity(0.5)
                      : Colors.grey.withOpacity(0.25),
                  blurRadius: 10, // Slightly reduced blur
                  offset: const Offset(0, 5), // Slightly reduced offset
                ),
              ],
            ),
            child: const Column(
              children: [
                ProjectCard(
                  title: 'Theatre Ticket Management',
                  description:
                      'A desktop application built using Java Swing library, with the main window constructed using a JFrame. It provides a dedicated, graphical interface for box office staff to manage ticket sales and seating.',
                  imagePath: 'lib/assets/ticket.jpg',
                ),
                ProjectCard(
                  title: 'Petals & Paint Exhibit',
                  description:
                      'Petals and Paint is a fast, responsive virtual art gallery built using React and the Vite build tool. It showcases a curated collection of floral and nature-inspired artwork, utilizing modern components for a seamless, single-page application experience.',
                  imagePath: 'lib/assets/petals.jpg',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ProjectCard extends StatefulWidget {
  final String title;
  final String description;
  final String imagePath;

  const ProjectCard({
    super.key,
    required this.title,
    required this.description,
    required this.imagePath,
  });

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    // Define the primary border color based on hover state
    final Color borderColor = _isHovered
        ? (isDark
              ? Colors.orange.withOpacity(0.8)
              : Colors.blue.withOpacity(0.8))
        : Colors.grey.withOpacity(0.2);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
        // Reduced vertical margin from 10 to 6
        margin: const EdgeInsets.symmetric(
          vertical: 8,
        ), // Increased margin slightly
        decoration: BoxDecoration(
          color: isDark
              ? const Color(0xFF1E1E1E)
              : const Color.fromARGB(
                  255,
                  248,
                  248,
                  248,
                ), // Slightly lighter background
          // Increased border radius for a softer, pill-like shape
          borderRadius: BorderRadius.circular(25),
          // Removed the BoxShadow for a flatter design
          boxShadow: [],
          // Set the border as the primary design element
          border: Border.all(
            color: borderColor,
            width: 2.0, // Thicker border for visual impact
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image (Reduced height from 200 to 150)
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(
                  23,
                ), // Matches container radius minus border width
              ),
              child: Image.asset(
                widget.imagePath,
                width: double.infinity,
                height: 150, // Minimized height
                fit: BoxFit.cover,
              ),
            ),

            // Stronger Divider
            Container(
              height: 1,
              width: double.infinity,
              color:
                  borderColor, // Divider color matches the border/hover color
            ),

            // Text content (Reduced all padding from 18 to 12)
            Padding(
              padding: const EdgeInsets.all(
                16,
              ), // Increased padding slightly for content
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title (left-aligned)
                  Text(
                    widget.title,
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: isDark ? Colors.white : Colors.black87,
                      letterSpacing: 0.4,
                    ),
                  ),
                  const SizedBox(height: 8), // Increased spacing
                  // Description (left-aligned)
                  Text(
                    widget.description,
                    style: TextStyle(
                      color: isDark
                          ? Colors.grey.shade400
                          : Colors.grey.shade700,
                      height: 1.5,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

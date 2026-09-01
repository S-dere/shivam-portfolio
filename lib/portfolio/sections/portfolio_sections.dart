import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_tilt/flutter_tilt.dart';
import 'package:portfolio/portfolio/widgets/animated_card.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:ui';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Container(
      height: MediaQuery.of(context).size.height,
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: isMobile
          ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: _buildHeroContent(context, isMobile: true),
            )
          : Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: _buildHeroContent(context, isMobile: false),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Center(child: _buildProfileImage(context)),
                ),
              ],
            ),
    );
  }

  List<Widget> _buildHeroContent(
    BuildContext context, {
    required bool isMobile,
  }) {
    return [
      Text(
        "HELLO, I'M",
        style: GoogleFonts.outfit(
          fontSize: isMobile ? 18 : 24,
          fontWeight: FontWeight.w300,
          letterSpacing: 8,
          color: const Color(0xFF00F2FF),
        ),
      ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.2),
      const SizedBox(height: 10),
      Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: "Shivam Dere\n",
                  style: GoogleFonts.outfit(color: Colors.white),
                ),
                TextSpan(
                  text: "Flutter Developer",
                  style: GoogleFonts.outfit(color: const Color(0xFF00F2FF)),
                ),
              ],
            ),
            style: GoogleFonts.outfit(
              fontSize: isMobile ? 48 : 80,
              fontWeight: FontWeight.w700,
              height: 1.1,
              letterSpacing: -2,
            ),
          )
          .animate()
          .fadeIn(delay: 200.ms, duration: 800.ms)
          .scale(begin: const Offset(0.8, 0.8)),
      const SizedBox(height: 30),
      Text(
        "Building scalable Flutter applications with seamless user experiences.",
        style: GoogleFonts.outfit(
          fontSize: isMobile ? 16 : 20,
          color: Colors.white70,
        ),
      ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2),
      if (isMobile) ...[
        const SizedBox(height: 40),
        Center(child: _buildProfileImage(context)),
      ],
    ];
  }

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  Widget _buildProfileImage(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;
    return Tilt(
          borderRadius: BorderRadius.circular(200),
          tiltConfig: TiltConfig(
            angle: 15,
            enableRevert: true,
            enableGestureTouch: !isMobile,
            enableGestureHover: true,
          ),
          child: Container(
            width: isMobile ? 320 : 450,
            height: isMobile ? 320 : 450,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: const Color(0xFF00F2FF).withOpacity(0.3),
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF00F2FF).withOpacity(0.1),
                  blurRadius: 30,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: ClipOval(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  color: Colors.white.withOpacity(0.05),
                  child: Image.asset(
                    'assets/images/post1..png',
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(
                        Icons.person_outline,
                        size: isMobile ? 150 : 220,
                        color: const Color(0xFF00F2FF).withOpacity(0.5),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        )
        .animate(onPlay: (controller) => controller.repeat(reverse: true))
        .moveY(
          begin: -15,
          end: 15,
          duration: 3.seconds,
          curve: Curves.easeInOut,
        )
        .animate()
        .fadeIn(delay: 800.ms)
        .scale(begin: const Offset(0.9, 0.9));
  }
}

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 40,
        vertical: isMobile ? 40 : 60,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "PROFESSIONAL SUMMARY",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w300,
              letterSpacing: 4,
              color: Color(0xFF00F2FF),
            ),
          ).animate().fadeIn(duration: 600.ms).slideX(begin: -0.2),
          const SizedBox(height: 10),
          Text(
            "ABOUT ME",
            style: TextStyle(
              fontSize: isMobile ? 28 : 32,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 25),
          AnimatedCard(
            width: double.infinity,
            child: Text(
              "As a passionate Flutter Developer, I specialize in building high-performance, cross-platform mobile applications with clean architecture and intuitive user interfaces. My technical expertise is strengthened through hands-on experience in developing real-world applications using Flutter, GetX, and RESTful APIs. I focus on writing scalable and maintainable code while delivering seamless user experiences",
              style: GoogleFonts.outfit(
                fontSize: isMobile ? 16 : 18,
                height: 1.6,
                color: Colors.white.withValues(alpha: 0.8),
                fontWeight: FontWeight.w300,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 40,
        vertical: isMobile ? 40 : 60,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "EXPERIENCE",
            style: GoogleFonts.outfit(
              fontSize: isMobile ? 28 : 32,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 30),
          AnimatedCard(
            width: double.infinity,
            child: isMobile
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: _buildExperienceItems(isMobile),
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.work_outline,
                        size: 40,
                        color: Color(0xFF00F2FF),
                      ),
                      const SizedBox(width: 30),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: _buildExperienceItems(isMobile),
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildExperienceItems(bool isMobile) {
    final responsibilities = [
      "Developed and maintained highly responsive, cross-platform mobile applications using Flutter and Dart.",
      "Designed and implemented intuitive user interfaces with complex animations and state management.",
      "Integrated RESTful APIs seamlessly to handle user authentication, data fetching, and real-time updates.",
      "Optimized app performance and reduced load times by implementing efficient widget rebuilding strategies.",
      "Collaborated closely with UI/UX designers and backend developers to deliver seamless end-to-end user experiences.",
      "Implemented secure local storage solutions and state persistence for offline capabilities.",
      "Utilized Git for version control, code reviews, and collaborative team development.",
      "Participated in rigorous debugging, testing, and troubleshooting to ensure crash-free production releases.",
    ];

    return [
      Text(
        "Flutter Developer",
        style: GoogleFonts.outfit(
          fontSize: isMobile ? 22 : 26,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      const SizedBox(height: 8),
      Text(
        "The BAAP Company – Paregaon, Sangamner, Ahilyanagar",
        style: GoogleFonts.outfit(
          fontSize: isMobile ? 16 : 18,
          color: const Color(0xFF00F2FF),
          fontWeight: FontWeight.w500,
        ),
      ),
      const SizedBox(height: 25),
      ...responsibilities.map(
        (res) => Padding(
          padding: const EdgeInsets.only(bottom: 12.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.only(top: 8),
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: Color(0xFF00F2FF),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Text(
                  res,
                  style: GoogleFonts.outfit(
                    fontSize: isMobile ? 14 : 16,
                    color: Colors.white.withValues(alpha: 0.8),
                    height: 1.6,
                    fontWeight: FontWeight.w300,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 30),
      Text(
        "Tech Stack:",
        style: GoogleFonts.outfit(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      const SizedBox(height: 15),
      Wrap(
        spacing: 10,
        runSpacing: 10,
        children:
            [
                  "Flutter",
                  "Firebase",
                  "MYSQL",
                  "GitHub",
                  "GitLab",
                  "Git",
                  "HTML",
                  "CSS",
                  "React.JS",
                ]
                .map(
                  (tech) => Chip(
                    label: Text(
                      tech,
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        color: const Color(0xFF00F2FF),
                      ),
                    ),
                    backgroundColor: const Color(
                      0xFF00F2FF,
                    ).withValues(alpha: 0.1),
                    side: BorderSide(
                      color: const Color(0xFF00F2FF).withValues(alpha: 0.2),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                  ),
                )
                .toList(),
      ),
    ];
  }
}

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    final techSkills = [
      "Flutter",
      "Firebase",
      "MySQL",
      "JavaScript",
      "HTML",
      "CSS",
      "React.Js",
    ];
    final softSkills = [
      "Communication",
      "Problem Solving",
      "Critical Thinking",
    ];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 40,
        vertical: isMobile ? 40 : 10,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "SKILLS",
            style: GoogleFonts.outfit(
              fontSize: isMobile ? 28 : 32,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 10),
          _skillCategory("Technical Skills", techSkills, isMobile),
          const SizedBox(height: 30),
          _skillCategory("Soft Skills", softSkills, isMobile),
        ],
      ),
    );
  }

  Widget _skillCategory(String title, List<String> skills, bool isMobile) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: isMobile ? 18 : 20,
            fontWeight: FontWeight.w400,
            color: Colors.white54,
          ),
        ),
        const SizedBox(height: 15),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: skills
              .map(
                (skill) => Chip(
                  label: Text(
                    skill,
                    style: TextStyle(fontSize: isMobile ? 13 : 14),
                  ),
                  backgroundColor: Colors.white.withValues(alpha: 0.05),
                  side: const BorderSide(color: Color(0xFF00F2FF), width: 0.5),
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 12 : 20,
                    vertical: isMobile ? 8 : 12,
                  ),
                ).animate().shimmer(delay: 1.seconds, duration: 2.seconds),
              )
              .toList(),
        ),
      ],
    );
  }
}

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 40,
        vertical: isMobile ? 40 : 80,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "MY JOURNEY",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w300,
              letterSpacing: 4,
              color: Color(0xFF00F2FF),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            "EDUCATION",
            style: TextStyle(
              fontSize: isMobile ? 28 : 32,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 20),
          _buildTimeline(context),
        ],
      ),
    );
  }

  Widget _buildTimeline(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;
    final List<Map<String, String>> education = [
      {
        "degree": "Bachelor of Computer Application",
        "college": "Mysore University, Karnataka",
        "period": "BCA Degree (2024-2027)",
      },
    ];

    return Column(
      children: education.map((item) {
        int index = education.indexOf(item);
        bool isLast = index == education.length - 1;

        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Container(
                    width: 16,
                    height: 16,
                    decoration: BoxDecoration(
                      color: const Color(0xFF00F2FF),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF00F2FF).withValues(alpha: 0.5),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                  ).animate().scale(delay: (index * 200).ms),
                  if (!isLast)
                    Expanded(
                      child: Container(
                        width: 2,
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                    ),
                ],
              ),
              SizedBox(width: isMobile ? 15 : 30),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 30),
                  child: AnimatedCard(
                    width: double.infinity,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item["degree"]!,
                          style: TextStyle(
                            fontSize: isMobile ? 16 : 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          item["college"]!,
                          style: TextStyle(
                            fontSize: isMobile ? 14 : 16,
                            color: Colors.white60,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          item["period"]!,
                          style: TextStyle(
                            fontSize: isMobile ? 11 : 12,
                            color: const Color(0xFF00F2FF),
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 40,
        vertical: isMobile ? 40 : 20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "PROJECTS",
            style: GoogleFonts.outfit(
              fontSize: isMobile ? 28 : 32,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 10),
          isMobile
              ? Column(
                  children: [
                    _buildProjectCard(
                      context,
                      isMobile,
                      "Goyant",
                      "Goyant is a location-based mobile application that allows users to easily discover nearby places, services, and businesses in real time. Users can explore different categories, find relevant services around them, and get personalized recommendations based on their preferences. The app provides smooth navigation, real-time updates, and accurate information through API integration, making it easy for users to quickly find what they need.",
                      "https://play.google.com/store/apps/details?id=com.goyant.travel&hl=en_IN",
                    ),
                    const SizedBox(height: 20),
                    _buildProjectCard(
                      context,
                      isMobile,
                      "Goyant Business",
                      "Goyant Business is a platform designed for business owners to manage and grow their presence within the Goyant ecosystem. It enables businesses to list their services, manage profiles, and connect with nearby customers in real time. The application provides intuitive tools for updating service details, handling listings, and tracking customer interactions. With a clean interface, real-time updates, and seamless API integration, Goyant Business helps improve visibility, attract customers, and streamline business operations.",
                      "https://play.google.com/store/apps/details?id=com.goyant.business.app&hl=en_IN",
                    ),
                  ],
                )
              : IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: _buildProjectCard(
                          context,
                          isMobile,
                          "Goyant",
                          "Goyant is a location-based mobile application that allows users to easily discover nearby places, services, and businesses in real time. Users can explore different categories, find relevant services around them, and get personalized recommendations based on their preferences. The app provides smooth navigation, real-time updates, and accurate information through API integration, making it easy for users to quickly find what they need.",
                          "https://play.google.com/store/apps/details?id=com.goyant.travel&hl=en_IN",
                        ),
                      ),
                      const SizedBox(width: 30),
                      Expanded(
                        child: _buildProjectCard(
                          context,
                          isMobile,
                          "Goyant Business",
                          "Goyant Business is a platform designed for business owners to manage and grow their presence within the Goyant ecosystem. It enables businesses to list their services, manage profiles, and connect with nearby customers in real time. The application provides intuitive tools for updating service details, handling listings, and tracking customer interactions. With a clean interface, real-time updates, and seamless API integration, Goyant Business helps improve visibility, attract customers, and streamline business operations.",
                          "https://play.google.com/store/apps/details?id=com.goyant.business.app&hl=en_IN",
                        ),
                      ),
                    ],
                  ),
                ),
        ],
      ),
    );
  }

  Widget _buildProjectCard(
    BuildContext context,
    bool isMobile,
    String title,
    String description,
    String url,
  ) {
    return AnimatedCard(
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: GoogleFonts.outfit(
                  fontSize: isMobile ? 22 : 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.open_in_new, color: Color(0xFF00F2FF)),
                onPressed: () => _launchURL(url),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            description,
            style: GoogleFonts.outfit(
              fontSize: isMobile ? 14 : 16,
              color: Colors.white.withValues(alpha: 0.8),
              height: 1.6,
              fontWeight: FontWeight.w300,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }
}

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 40,
        vertical: isMobile ? 60 : 100,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "LET'S CONNECT",
            style: TextStyle(
              fontSize: isMobile ? 28 : 32,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 50),
          Wrap(
            spacing: 15,
            runSpacing: 15,
            children: [
              _socialButton(
                Icons.email,
                "Email",
                "mailto:shivamdere90@gmail.com",
                isMobile,
              ),
              _socialButton(
                Icons.link,
                "GitHub",
                "https://github.com/S-dere/shivam-portfolio",
                isMobile,
              ),
              _socialButton(
                Icons.work,
                "LinkedIn",
                "https://www.linkedin.com/in/shivam-dere-704310281",
                isMobile,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _socialButton(IconData icon, String label, String url, bool isMobile) {
    return InkWell(
      onTap: () => _launchURL(url),
      child: AnimatedCard(
        width: isMobile ? double.infinity : 150,
        height: isMobile ? 60 : 80,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: const Color(0xFF00F2FF)),
            const SizedBox(width: 15),
            Text(label, style: const TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }
}

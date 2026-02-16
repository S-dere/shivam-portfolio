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
              text: "Tushar More\n",
              style: GoogleFonts.outfit(
                color: Colors.white,
              ),
            ),
            TextSpan(
              text: "Software Developer",
              style: GoogleFonts.outfit(
                color: const Color(0xFF00F2FF),
              ),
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
        "Crafting robust backends and dynamic mobile experiences.",
        style: GoogleFonts.outfit(
          fontSize: isMobile ? 16 : 20,
          color: Colors.white70,
        ),
      ).animate().fadeIn(delay: 500.ms).slideY(begin: 0.2),
      const SizedBox(height: 30),
      Row(
        children: [
          _buildResumeButton(
            context,
            "VIEW RESUME",
            Icons.visibility_outlined,
            isMobile,
            () => _launchURL('assets/images/tushar-cv.pdf'),
          ),
          const SizedBox(width: 15),
          _buildResumeButton(
            context,
            "DOWNLOAD",
            Icons.download_outlined,
            isMobile,
            () => _launchURL('assets/images/tushar-cv.pdf'),
          ),
        ],
      ).animate().fadeIn(delay: 700.ms).slideY(begin: 0.2),
      if (isMobile) ...[
        const SizedBox(height: 40),
        Center(child: _buildProfileImage(context)),
      ],
    ];
  }

  Widget _buildResumeButton(
    BuildContext context,
    String label,
    IconData icon,
    bool isMobile,
    VoidCallback onPressed,
  ) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? 15 : 25,
          vertical: isMobile ? 10 : 15,
        ),
        decoration: BoxDecoration(
          color: label == "VIEW RESUME" 
            ? const Color(0xFF00F2FF).withOpacity(0.1) 
            : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: const Color(0xFF00F2FF).withOpacity(0.5),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: isMobile ? 18 : 20,
              color: const Color(0xFF00F2FF),
            ),
            const SizedBox(width: 10),
            Text(
              label,
              style: GoogleFonts.outfit(
                fontSize: isMobile ? 12 : 14,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF00F2FF),
                letterSpacing: 1.2,
              ),
            ),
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
                'assets/images/tushar_more.jpg',
                fit: BoxFit.cover,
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
        vertical: isMobile ? 40 : 60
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
              "As a driven Software Developer, I specialize in architecting high-performance backend systems and crafting fluid, intuitive user interfaces. My technical foundation is built on a diverse educational path and refined through hands-on experience in the industry. I am dedicated to continuous learning and pushing the boundaries of what's possible in digital experience design—bridging complex logic with elegant visuals to create products that not only function flawlessly but also inspire users.",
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
        vertical: isMobile ? 40 : 60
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
      "Developed and maintained scalable backend services using Node.js, Fastify, and TypeScript.",
      "Designed and implemented RESTful APIs for authentication, product management, user management, and business workflows.",
      "Built cross-platform mobile applications using Flutter and integrated backend APIs seamlessly.",
      "Managed relational databases including PostgreSQL and MySQL, handling schema design, queries, and performance optimization.",
      "Deployed full-stack applications on Render, ensuring production readiness and environment configuration.",
      "Collaborated with frontend and backend teams to design system architecture and API contracts.",
      "Implemented secure authentication mechanisms including OTP-based login and role-based access control.",
      "Used Git for version control, branching strategies, and collaborative development.",
      "Participated in debugging, performance tuning, and feature enhancements across multiple projects.",
    ];

    return [
      Text(
        "Software Developer",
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
      const SizedBox(height: 5),
      Text(
        "July 2025 – Present",
        style: GoogleFonts.outfit(
          fontSize: 14,
          color: Colors.white54,
          fontWeight: FontWeight.w300,
        ),
      ),
      const SizedBox(height: 25),
      ...responsibilities.map((res) => Padding(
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
          )),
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
        children: [
          "JavaScript", "TypeScript", "Node.js", "Fastify", "Flutter", 
          "PostgreSQL", "MySQL", "Git", "HTML", "CSS"
        ].map((tech) => Chip(
          label: Text(
            tech,
            style: GoogleFonts.outfit(
              fontSize: 12,
              color: const Color(0xFF00F2FF),
            ),
          ),
          backgroundColor: const Color(0xFF00F2FF).withValues(alpha: 0.1),
          side: BorderSide(color: const Color(0xFF00F2FF).withValues(alpha: 0.2)),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        )).toList(),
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
      "Node.js", "MySQL", "PostgreSQL", "Flutter", "HTML", "CSS", "JavaScript",
    ];
    final softSkills = [
      "Communication", "Problem Solving", "Critical Thinking",
    ];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 40, 
        vertical: isMobile ? 40 : 80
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
          const SizedBox(height: 40),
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
        vertical: isMobile ? 40 : 80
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
          const SizedBox(height: 50),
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
        "period": "BCA Degree (2023-2026)",
      },
      {
        "degree": "Diploma in Electronics & Telecommunication",
        "college": "Matoshri Collage of Engineering, Nashik",
        "period": "Technical Diploma (2019-2021)",
      },
      {
        "degree": "HSC",
        "college": "KGDM Collage, Niphad",
        "period": "Higher Secondary (2017-2019)",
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
class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 900;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 20 : 40, 
        vertical: isMobile ? 60 : 100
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
                "mailto:tusharmore0025@gmail.com",
                isMobile,
              ),
              _socialButton(
                Icons.link,
                "GitHub",
                "https://gitlab.com/tusharmore0025",
                isMobile,
              ),
              _socialButton(
                Icons.work,
                "LinkedIn",
                "https://www.linkedin.com/in/tusharmore",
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

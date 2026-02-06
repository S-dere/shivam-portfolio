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
      Text(
            "Tushar More\nSoftware Developer",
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
      if (isMobile) ...[
        const SizedBox(height: 40),
        Center(child: _buildProfileImage(context)),
      ],
    ];
  }

  Widget _buildProfileImage(BuildContext context) {
    return Tilt(
      tiltConfig: const TiltConfig(
        angle: 15,
        enableRevert: true,
      ),
      child: Container(
        width: 350,
        height: 350,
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
                'assets/images/profile.png',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.person_outline,
                    size: 180,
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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 60),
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
          const Text(
            "ABOUT ME",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 25),
          AnimatedCard(
            width: double.infinity,
            height: 220,
            child: SingleChildScrollView(
              child: Text(
                "As a driven Software Developer, I specialize in architecting high-performance backend systems and crafting fluid, intuitive user interfaces. My technical foundation is built on a diverse educational path and refined through hands-on experience in the industry. I am dedicated to continuous learning and pushing the boundaries of what's possible in digital experience design—bridging complex logic with elegant visuals to create products that not only function flawlessly but also inspire users.",
                style: GoogleFonts.outfit(
                  fontSize: 18,
                  height: 1.6,
                  color: Colors.white.withValues(alpha: 0.8),
                  fontWeight: FontWeight.w300,
                ),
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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 60),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "EXPERIENCE",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 30),
          AnimatedCard(
            width: double.infinity,
            height: 150,
            child: Row(
              children: [
                const Icon(
                  Icons.work_outline,
                  size: 40,
                  color: Color(0xFF00F2FF),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "Backend Developer",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        "The BAAP Company, Paregaon, Sangamner",
                        style: TextStyle(
                          fontSize: 18,
                          color: Color(0xFF00F2FF),
                        ),
                      ),
                      Text(
                        "Present",
                        style: TextStyle(fontSize: 14, color: Colors.white54),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final techSkills = [
      "Node.js",
      "MySQL",
      "PostgreSQL",
      "Flutter",
      "HTML",
      "CSS",
      "JavaScript",
    ];
    final softSkills = [
      "Communication",
      "Problem Solving",
      "Critical Thinking",
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "SKILLS",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 40),
          _skillCategory("Technical Skills", techSkills),
          const SizedBox(height: 30),
          _skillCategory("Soft Skills", softSkills),
        ],
      ),
    );
  }

  Widget _skillCategory(String title, List<String> skills) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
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
                  label: Text(skill),
                  backgroundColor: Colors.white.withValues(alpha: 0.05),
                  side: const BorderSide(color: Color(0xFF00F2FF), width: 0.5),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 80),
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
          const Text(
            "EDUCATION",
            style: TextStyle(
              fontSize: 32,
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
                    width: 20,
                    height: 20,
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
              const SizedBox(width: 30),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 30),
                  child: AnimatedCard(
                    width: double.infinity,
                    height: 120,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item["degree"]!,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          item["college"]!,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white60,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          item["period"]!,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF00F2FF),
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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 60),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "WORKED ON PROJECTS",
            style: GoogleFonts.outfit(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 40),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.5,
            ),
            itemCount: 2,
            itemBuilder: (context, index) {
              return AnimatedCard(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      [Icons.rocket_launch, Icons.layers][index],
                      size: 50,
                      color: const Color(0xFF00F2FF),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      [
                        "TREECOIN (Finance Mobile App)",
                        "JEEVAN TRUCKS (Truck Booking App)",
                      ][index],
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "High-performance application built with Node JS backend.",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white60),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 100),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "LET'S CONNECT",
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 50),
          Row(
            children: [
              _socialButton(
                Icons.email,
                "Email",
                "mailto:tusharmore0025@gmail.com", 
              ),
              const SizedBox(width: 10),
              _socialButton(
                Icons.link,
                "GitHub",
                "https://github.com/tusharmore", 
              ),
              const SizedBox(width: 10),
              _socialButton(
                Icons.work,
                "LinkedIn",
                "https://www.linkedin.com/in/tusharmore",
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _socialButton(IconData icon, String label, String url) {
    return InkWell(
      // Makes it clickable
      onTap: () => _launchURL(url),
      child: AnimatedCard(
        width: 150,
        height: 100,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: const Color(0xFF00F2FF)),
            const SizedBox(height: 10),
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

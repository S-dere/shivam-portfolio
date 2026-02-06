import 'package:flutter/material.dart';
import 'theme/portfolio_theme.dart';
import 'widgets/metaball_background.dart';
import 'sections/portfolio_sections.dart';

class PortfolioPage extends StatefulWidget {
  const PortfolioPage({super.key});

  @override
  State<PortfolioPage> createState() => _PortfolioPageState();
}

class _PortfolioPageState extends State<PortfolioPage> {
  final ValueNotifier<Offset> _cursorPos = ValueNotifier(Offset.zero);
  final ValueNotifier<bool> _isHovering = ValueNotifier(false);

  @override
  Widget build(BuildContext context) {
    return Theme(
      data: PortfolioTheme.darkTheme,
      child: Scaffold(
        body: MouseRegion(
          onEnter: (_) => _isHovering.value = true,
          onExit: (_) => _isHovering.value = false,
          onHover: (event) => _cursorPos.value = event.localPosition,
          child: Stack(
            children: [
              MetaballBackground(
                cursorPos: _cursorPos,
                isHovering: _isHovering,
              ),
            SingleChildScrollView(
              child: Column(
                children: const [
                  HeroSection(),
                  AboutSection(),
                  ExperienceSection(),
                  SkillsSection(),
                  EducationSection(),
                  ProjectsSection(),
                  ContactSection(),
                  SizedBox(height: 100),
                ],
              ),
            ),
            // Custom Navigation Bar (Optional)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "PORTFOLIO",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        letterSpacing: 4,
                        color: Color(0xFF00F2FF),
                      ),
                    ),
                    Row(
                      children: ["Work", "About", "Contact"].map((e) => Padding(
                        padding: const EdgeInsets.only(left: 30),
                        child: Text(e, style: const TextStyle(fontWeight: FontWeight.w300)),
                      )).toList(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    ));
  }
}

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
    final isMobile = MediaQuery.of(context).size.width < 900;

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
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: const [
                    HeroSection(),
                    AboutSection(),
                    EducationSection(),
                    SkillsSection(),
                    ExperienceSection(),
                    ProjectsSection(),
                    ContactSection(),
                    SizedBox(height: 50),
                  ],
                ),
              ), 
            ],
          ),
        ),
      ),
    );
  }
}

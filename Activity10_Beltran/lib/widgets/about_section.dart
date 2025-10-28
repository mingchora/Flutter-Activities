import 'package:flutter/material.dart';
import 'package:feather_icons/feather_icons.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          // Header
          const CircleAvatar(
            radius: 50,
            backgroundImage: AssetImage('lib/assets/pic.jpg'),
          ),
          const SizedBox(height: 16),
          const Text(
            'Kamille Beltran',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Color(0xFFE2E8F0)),
          ),
          const Text(
            'Computer Engineering Student',
            style: TextStyle(fontSize: 18, color: Color(0xFFA78BFA)),
          ),
          const Text(
            'Cebu Technological University',
            style: TextStyle(color: Color(0xFFE2E8F0)),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(icon: const Icon(FeatherIcons.github, color: Color(0xFFE2E8F0)), onPressed: () {}),
              IconButton(icon: const Icon(FeatherIcons.linkedin, color: Color(0xFFE2E8F0)), onPressed: () {}),
              IconButton(icon: const Icon(FeatherIcons.mail, color: Color(0xFFE2E8F0)), onPressed: () {}),
            ],
          ),
          const SizedBox(height: 32),
          // About Content
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF1e293b),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(FeatherIcons.user, color: Color(0xFFD8B4FE)),
                    const SizedBox(width: 8),
                    const Text(
                      'About Me',
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFFD8B4FE)),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  'Hello! I\'m Kamille Beltran, a passionate 21-year-old Computer Engineering student currently in my 4th year at Cebu Technological University. I specialize in embedded systems development and have hands-on experience with microcontrollers, IoT devices, and hardware-software integration.',
                  style: TextStyle(color: Color(0xFFE2E8F0)),
                ),
                const SizedBox(height: 16),
                const Text(
                  'My academic journey has equipped me with strong problem-solving skills and a solid foundation in digital logic design, computer architecture, and network protocols. I\'m particularly interested in the intersection of hardware and software, where I can apply my knowledge of both domains to create innovative solutions.',
                  style: TextStyle(color: Color(0xFFE2E8F0)),
                ),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1e1b4b),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(FeatherIcons.book, color: Color(0xFFA78BFA)),
                          const SizedBox(width: 8),
                          const Text(
                            'Education',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFA78BFA)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Cebu Technological University (Main Campus)- BS in Computer Engineering (2022-2026)\nUniversity of The Visayas (Dalaguete Campus) - Accountancy and Business Management (2020-2022)\nDalaguete National High School - Grade 10 (2019-2020)\nCawayan National High School - Grade 7-9(2016-2019)\nLanao Elementary School - Grade 1-6 (2010-2016)',

                        style: TextStyle(color: Color(0xFFE2E8F0)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1e1b4b),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(FeatherIcons.code, color: Color(0xFFA78BFA)),
                          const SizedBox(width: 8),
                          const Text(
                            'Programming Languages',
                            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFA78BFA)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        '• C/C++ (Embedded Systems)\n• Python (Data Analysis, Automation)\n• JavaScript (Web Development)\n• Java (OOP Principles)\n• Verilog/VHDL (FPGA Programming)',
                        style: TextStyle(color: Color(0xFFE2E8F0)),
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
import 'package:flutter/material.dart';
import 'package:feather_icons/feather_icons.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(FeatherIcons.tool, color: Color(0xFFD8B4FE)),
              const SizedBox(width: 8),
              const Text(
                'Technical Skills',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFFD8B4FE)),
              ),
            ],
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
                Wrap(
                  spacing: 8,
                  children: [
                    Chip(label: const Text('Embedded C'), backgroundColor: Colors.blue),
                    Chip(label: const Text('Python'), backgroundColor: Colors.purple),
                    Chip(label: const Text('JavaScript'), backgroundColor: Colors.green),
                    Chip(label: const Text('Java'), backgroundColor: Colors.yellow),
                    Chip(label: const Text('Verilog'), backgroundColor: Colors.red),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Strong foundation in multiple programming paradigms including OOP, functional programming, and hardware description languages.',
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
                    const Icon(FeatherIcons.cpu, color: Color(0xFFA78BFA)),
                    const SizedBox(width: 8),
                    const Text(
                      'Embedded Systems',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFA78BFA)),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    Chip(label: const Text('RTOS'), backgroundColor: Colors.green),
                    Chip(label: const Text('ARM Cortex'), backgroundColor: Colors.indigo),
                    Chip(label: const Text('IoT'), backgroundColor: Colors.red[100]),
                    Chip(label: const Text('Arduino'), backgroundColor: Colors.purple),
                    Chip(label: const Text('ESP32'), backgroundColor: Colors.yellow),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Experience with microcontroller programming, sensor integration, and low-power embedded system design.',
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
                    const Icon(FeatherIcons.globe, color: Color(0xFFA78BFA)),
                    const SizedBox(width: 8),
                    const Text(
                      'Web Development',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFA78BFA)),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: [
                    Chip(label: const Text('HTML/CSS'), backgroundColor: Colors.blue),
                    Chip(label: const Text('JavaScript'), backgroundColor: Colors.yellow),
                    Chip(label: const Text('React'), backgroundColor: Colors.indigo),
                    Chip(label: const Text('Node.js'), backgroundColor: Colors.grey),
                    Chip(label: const Text('MongoDB'), backgroundColor: Colors.green),
                  ],
                ),
                const SizedBox(height: 8),
                const Text(
                  'Full-stack development experience building responsive web applications with modern frameworks and databases.',
                  style: TextStyle(color: Color(0xFFE2E8F0)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
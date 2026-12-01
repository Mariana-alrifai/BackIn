import 'package:flutter/material.dart';
import 'what_happened_page.dart';

// App colours, used on every page
const Color kBackground = Color(0xFF060C1F); // dark navy background
const Color kCard = Color(0xFF0E1834); // boxes
const Color kBorder = Color(0xFF1C2A4D); // box borders
const Color kAccent = Color(0xFF22D3EE); // light blue
const Color kGreen = Color(0xFF2EE6A6);
const Color kAmber = Color(0xFFFFB020);
const Color kRed = Color(0xFFFF4D6D);
const Color kMuted = Color(0xFF8193B5); // grey-blue text

void main() {
  runApp(const BackInApp());
}

class BackInApp extends StatelessWidget {
  const BackInApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BackIn',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: kBackground,
        colorScheme: ColorScheme.fromSeed(
          seedColor: kAccent,
          brightness: Brightness.dark,
        ),
      ),
      // The first page the user sees
      home: const WhatHappenedPage(),
    );
  }
}

// ---------- Small widgets I reuse on all pages ----------

// Page background: navy with a soft blue glow at the top
class PageBackground extends StatelessWidget {
  final Widget child;

  const PageBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
          colors: [Color(0xFF0B3A4F), kBackground, kBackground, Color(0xFF07261F)],
          stops: [0.0, 0.35, 0.75, 1.0],
        ),
      ),
      child: SafeArea(child: child),
    );
  }
}

// Title bar with a back button (used on pages 2 and 3)
class PageHeader extends StatelessWidget {
  final String title;

  const PageHeader(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: kCard,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: kBorder),
            ),
            child: const Icon(Icons.chevron_left, color: kAccent),
          ),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

// A rounded box
class InfoBox extends StatelessWidget {
  final Widget child;
  final Color color;
  final Color borderColor;

  const InfoBox({
    super.key,
    required this.child,
    this.color = kCard,
    this.borderColor = kBorder,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor),
      ),
      child: child,
    );
  }
}

// A small blue title above each group of questions
class SectionTitle extends StatelessWidget {
  final String text;

  const SectionTitle(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 14, bottom: 8),
      child: Text(
        text.toUpperCase(),
        style: const TextStyle(
          color: kAccent,
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

// A rounded box around a radio button or a checkbox.
// It lights up when it is selected.
class OptionBox extends StatelessWidget {
  final bool selected;
  final Color color;
  final Widget control; // the Radio or Checkbox widget
  final String label;
  final VoidCallback onTap;

  const OptionBox({
    super.key,
    required this.selected,
    required this.color,
    required this.control,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        decoration: BoxDecoration(
          color: selected ? color.withAlpha(25) : kCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: selected ? color.withAlpha(150) : kBorder),
        ),
        child: Row(
          children: [
            control,
            Expanded(child: Text(label, style: const TextStyle(fontSize: 15))),
          ],
        ),
      ),
    );
  }
}

// The big blue-to-green button
class GradientButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const GradientButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 54,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(colors: [kAccent, kGreen]),
          boxShadow: [
            BoxShadow(color: kGreen.withAlpha(90), blurRadius: 18),
          ],
        ),
        child: Text(
          text,
          style: const TextStyle(
            color: kBackground,
            fontSize: 16,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }
}

// A button with only a blue border
class BorderButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final VoidCallback onPressed;

  const BorderButton({
    super.key,
    required this.text,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: kAccent.withAlpha(130), width: 1.5),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: kAccent, size: 20),
            const SizedBox(width: 8),
            Text(
              text,
              style: const TextStyle(color: kAccent, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}

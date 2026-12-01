import 'package:flutter/material.dart';
import 'main.dart';
import 'password_page.dart';
import 'recovery_calculator.dart';
import 'recovery_plan_page.dart';

// PAGE 1: welcome message and questions about the hacked account
class WhatHappenedPage extends StatefulWidget {
  const WhatHappenedPage({super.key});

  @override
  State<WhatHappenedPage> createState() => _WhatHappenedPageState();
}

class _WhatHappenedPageState extends State<WhatHappenedPage> {
  // The user's answers (they change when the user taps)
  String account = 'WhatsApp';
  String when = 'Today';
  String? situation; // empty until the user picks one
  bool hasPhone = false;
  bool hasEmail = false;
  bool hasTwoStep = false;

  final List<String> accounts = ['WhatsApp', 'Instagram', 'Gmail'];
  final List<String> times = ['Less than 1 hour', 'Today', 'This week', 'Longer'];
  final List<String> situations = [
    "I can't log in",
    'Strange messages were sent',
    'Unknown login alert',
    'My password was changed',
  ];

  // Runs when the user taps "Show my plan"
  void showPlan() {
    if (situation == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please choose what is happening.')),
      );
      return;
    }

    RecoveryResult result = RecoveryCalculator.calculate(
      account: account,
      when: when,
      situation: situation!,
      hasPhone: hasPhone,
      hasEmail: hasEmail,
      hasTwoStep: hasTwoStep,
    );

    // Open page 2 and send it the result
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => RecoveryPlanPage(result: result)),
    );
  }

  // A drop-down menu inside a rounded box
  Widget dropdown(String value, List<String> items, ValueChanged<String?> onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: kCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kBorder),
      ),
      child: DropdownButton<String>(
        value: value,
        isExpanded: true,
        underline: const SizedBox(),
        dropdownColor: kCard,
        iconEnabledColor: kAccent,
        items: items
            .map((item) => DropdownMenuItem(value: item, child: Text(item)))
            .toList(),
        onChanged: onChanged,
      ),
    );
  }

  // A checkbox inside a rounded box
  Widget checkOption(String label, bool value, ValueChanged<bool> onChanged) {
    return OptionBox(
      selected: value,
      color: kGreen,
      label: label,
      onTap: () => setState(() => onChanged(!value)),
      control: Checkbox(
        value: value,
        activeColor: kGreen,
        checkColor: kBackground,
        onChanged: (v) => setState(() => onChanged(v!)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageBackground(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            // Header: logo, app name and a button for the password check
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    gradient: const LinearGradient(
                      colors: [Color(0xFF0891B2), kGreen],
                    ),
                    boxShadow: [BoxShadow(color: kAccent.withAlpha(110), blurRadius: 18)],
                  ),
                  child: const Icon(Icons.lock_open, color: kBackground),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'BackIn',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: kAccent,
                        ),
                      ),
                      Text(
                        'Account recovery guide',
                        style: TextStyle(color: kMuted, fontSize: 13),
                      ),
                    ],
                  ),
                ),
                // Opens page 3 directly
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const PasswordPage()),
                    );
                  },
                  child: Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: kAccent.withAlpha(25),
                      border: Border.all(color: kAccent.withAlpha(130)),
                    ),
                    child: const Icon(Icons.lock, color: kAccent, size: 20),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Welcome card
            InfoBox(
              color: const Color(0xFF0E2A44),
              borderColor: kAccent.withAlpha(80),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '👋 Welcome!',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: kAccent,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Don't panic. Answer a few questions and we'll help you "
                    'get your account back.',
                    style: TextStyle(height: 1.4),
                  ),
                ],
              ),
            ),

            // Drop-down menus: which account and when
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SectionTitle('Account'),
                      dropdown(account, accounts, (value) {
                        setState(() => account = value!);
                      }),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SectionTitle('When?'),
                      dropdown(when, times, (value) {
                        setState(() => when = value!);
                      }),
                    ],
                  ),
                ),
              ],
            ),

            // Radio buttons: what is happening
            const SectionTitle('What is happening?'),
            RadioGroup<String>(
              groupValue: situation,
              onChanged: (value) => setState(() => situation = value),
              child: Column(
                children: situations
                    .map((s) => OptionBox(
                          selected: situation == s,
                          color: kAccent,
                          label: s,
                          onTap: () => setState(() => situation = s),
                          control: Radio<String>(value: s, activeColor: kAccent),
                        ))
                    .toList(),
              ),
            ),

            // Checkboxes: what the user still has
            const SectionTitle('What do you still have?'),
            checkOption('My phone number', hasPhone, (v) => hasPhone = v),
            checkOption('My email', hasEmail, (v) => hasEmail = v),
            checkOption('Two-step verification', hasTwoStep, (v) => hasTwoStep = v),
            const SizedBox(height: 14),

            // Main button
            GradientButton(text: 'SHOW MY PLAN', onPressed: showPlan),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

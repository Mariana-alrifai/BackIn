import 'package:flutter/material.dart';
import 'main.dart';
import 'password_calculator.dart';

// PAGE 3: how long would a hacker need to crack the new password?
class PasswordPage extends StatefulWidget {
  const PasswordPage({super.key});

  @override
  State<PasswordPage> createState() => _PasswordPageState();
}

class _PasswordPageState extends State<PasswordPage> {
  // The user's answers
  int length = 8;
  bool lower = true;
  bool upper = false;
  bool numbers = true;
  bool symbols = false;
  bool proHacker = false;

  PasswordResult? result; // empty until "Calculate" is tapped

  void calculate() {
    if (!lower && !upper && !numbers && !symbols) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Choose at least one character type.')),
      );
      return;
    }
    setState(() {
      result = PasswordCalculator.calculate(
        length: length,
        lower: lower,
        upper: upper,
        numbers: numbers,
        symbols: symbols,
        proHacker: proHacker,
      );
    });
  }

  // Green, amber or red depending on the strength
  Color levelColor(String level) {
    if (level == 'STRONG') return kGreen;
    if (level == 'MEDIUM') return kAmber;
    return kRed;
  }

  // A checkbox inside a rounded box (also clears the old result)
  Widget typeBox(String label, bool value, ValueChanged<bool> onChanged) {
    return OptionBox(
      selected: value,
      color: kGreen,
      label: label,
      onTap: () => setState(() {
        onChanged(!value);
        result = null;
      }),
      control: Checkbox(
        value: value,
        activeColor: kGreen,
        checkColor: kBackground,
        onChanged: (v) => setState(() {
          onChanged(v!);
          result = null;
        }),
      ),
    );
  }

  // A radio button inside a rounded box
  Widget hackerBox(String label, bool value) {
    return OptionBox(
      selected: proHacker == value,
      color: kAccent,
      label: label,
      onTap: () => setState(() {
        proHacker = value;
        result = null;
      }),
      control: Radio<bool>(value: value, activeColor: kAccent),
    );
  }

  // The square - and + buttons
  Widget lengthButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: kAccent.withAlpha(130)),
        ),
        child: Icon(icon, color: kAccent),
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
            const PageHeader('Password check'),
            const SizedBox(height: 14),

            // Privacy note
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(
                    color: kAccent.withAlpha(20),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: kAccent.withAlpha(80)),
                  ),
                  child: const Text(
                    '● You never type your real password',
                    style: TextStyle(color: Color(0xFFBDEFFA), fontSize: 12.5),
                  ),
                ),
              ],
            ),

            // Password length with - and + buttons
            const SectionTitle('Password length'),
            InfoBox(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  lengthButton(Icons.remove, () => setState(() {
                        if (length > 4) length--;
                        result = null;
                      })),
                  Text.rich(
                    TextSpan(children: [
                      TextSpan(
                        text: '$length ',
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                      ),
                      const TextSpan(
                        text: 'characters',
                        style: TextStyle(color: kMuted),
                      ),
                    ]),
                  ),
                  lengthButton(Icons.add, () => setState(() {
                        if (length < 30) length++;
                        result = null;
                      })),
                ],
              ),
            ),

            // Checkboxes: character types (2 per row)
            const SectionTitle('It uses...'),
            Row(
              children: [
                Expanded(child: typeBox('Lowercase', lower, (v) => lower = v)),
                const SizedBox(width: 8),
                Expanded(child: typeBox('Uppercase', upper, (v) => upper = v)),
              ],
            ),
            Row(
              children: [
                Expanded(child: typeBox('Numbers', numbers, (v) => numbers = v)),
                const SizedBox(width: 8),
                Expanded(child: typeBox('Symbols', symbols, (v) => symbols = v)),
              ],
            ),

            // Radio buttons: attacker speed
            const SectionTitle('Attacker speed'),
            RadioGroup<bool>(
              groupValue: proHacker,
              onChanged: (value) => setState(() {
                proHacker = value!;
                result = null;
              }),
              child: Row(
                children: [
                  Expanded(child: hackerBox('Basic hacker', false)),
                  const SizedBox(width: 8),
                  Expanded(child: hackerBox('Pro hacker', true)),
                ],
              ),
            ),
            const SizedBox(height: 10),

            GradientButton(text: 'CALCULATE', onPressed: calculate),
            const SizedBox(height: 14),

            // The result box (only shown after "Calculate")
            if (result != null)
              InfoBox(
                color: levelColor(result!.level).withAlpha(30),
                borderColor: levelColor(result!.level).withAlpha(130),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      result!.level,
                      style: TextStyle(
                        color: levelColor(result!.level),
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const Text(
                      'Could be cracked in about',
                      style: TextStyle(color: kMuted, fontSize: 13),
                    ),
                    Text(
                      result!.timeText,
                      style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 8),
                    // Shows the maths
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: kBackground.withAlpha(150),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        '${result!.pool} characters ^ $length = '
                        '${PasswordCalculator.formatBig(result!.combinations)}\n'
                        '÷ ${proHacker ? '100 billion' : '1 billion'} guesses/sec ÷ 2',
                        style: const TextStyle(
                          fontFamily: 'monospace',
                          fontSize: 12.5,
                          color: Color(0xFFC9D6F0),
                          height: 1.5,
                        ),
                      ),
                    ),
                    if (result!.level != 'STRONG')
                      const Padding(
                        padding: EdgeInsets.only(top: 8),
                        child: Text(
                          '💡 Add uppercase and symbols, and make it longer.',
                          style: TextStyle(fontSize: 13),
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

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'main.dart';
import 'password_page.dart';
import 'recovery_calculator.dart';

// PAGE 2: recovery chance, estimated time and the steps
class RecoveryPlanPage extends StatefulWidget {
  final RecoveryResult result; // sent from page 1

  const RecoveryPlanPage({super.key, required this.result});

  @override
  State<RecoveryPlanPage> createState() => _RecoveryPlanPageState();
}

class _RecoveryPlanPageState extends State<RecoveryPlanPage> {
  // Remembers which steps the user has ticked
  late List<bool> done;

  final String warnMessage =
      'My account was hacked. Please ignore any messages from it asking '
      'for money or codes.';

  @override
  void initState() {
    super.initState();
    done = List.filled(widget.result.steps.length, false);
  }

  // Green for a high score, amber for medium, red for low
  Color scoreColor(int score) {
    if (score >= 80) return kGreen;
    if (score >= 50) return kAmber;
    return kRed;
  }

  @override
  Widget build(BuildContext context) {
    RecoveryResult result = widget.result;
    Color color = scoreColor(result.score);

    return Scaffold(
      body: PageBackground(
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            const PageHeader('Recovery plan'),
            const SizedBox(height: 16),

            // Red "act now" box
            InfoBox(
              color: const Color(0xFF2A1230),
              borderColor: kRed.withAlpha(130),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '⚠ ACT NOW',
                    style: TextStyle(
                      color: kRed,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      letterSpacing: 0.8,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    result.urgency,
                    style: const TextStyle(color: Color(0xFFFFC9D3)),
                  ),
                ],
              ),
            ),

            // Recovery chance and estimated time, side by side
            Row(
              children: [
                Expanded(
                  child: InfoBox(
                    child: Row(
                      children: [
                        SizedBox(
                          width: 58,
                          height: 58,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              SizedBox(
                                width: 58,
                                height: 58,
                                child: CircularProgressIndicator(
                                  value: result.score / 100,
                                  strokeWidth: 6,
                                  color: color,
                                  backgroundColor: kBorder,
                                ),
                              ),
                              Text(
                                '${result.score}%',
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: Text(
                            'Recovery chance',
                            style: TextStyle(color: kMuted, fontSize: 12.5),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: InfoBox(
                    child: Row(
                      children: [
                        const Icon(Icons.timer_outlined, color: kAccent, size: 30),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                result.time,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const Text(
                                'Estimated time',
                                style: TextStyle(color: kMuted, fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // The steps, with checkboxes
            const SectionTitle('Your steps'),
            for (int i = 0; i < result.steps.length; i++)
              OptionBox(
                selected: done[i],
                color: kGreen,
                label: '${i + 1}. ${result.steps[i]}',
                onTap: () => setState(() => done[i] = !done[i]),
                control: Checkbox(
                  value: done[i],
                  activeColor: kGreen,
                  checkColor: kBackground,
                  onChanged: (value) => setState(() => done[i] = value!),
                ),
              ),

            // Message to copy and send to friends
            const SizedBox(height: 6),
            InfoBox(
              color: const Color(0xFF0D2A33),
              borderColor: kGreen.withAlpha(90),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Message to your friends',
                    style: TextStyle(color: kGreen, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text('"$warnMessage"', style: const TextStyle(height: 1.4)),
                  const SizedBox(height: 6),
                  OutlinedButton.icon(
                    icon: const Icon(Icons.copy, size: 16),
                    label: const Text('Copy'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: kGreen,
                      side: BorderSide(color: kGreen.withAlpha(130)),
                    ),
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: warnMessage));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Message copied')),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Buttons
            GradientButton(
              text: 'CHECK MY NEW PASSWORD  ›',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const PasswordPage()),
                );
              },
            ),
            const SizedBox(height: 10),
            // Go back to page 1
            BorderButton(
              text: 'Start over',
              icon: Icons.refresh,
              onPressed: () => Navigator.pop(context),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

// CALCULATION 1: the recovery score, the estimated time and the steps.

class RecoveryResult {
  final int score; // from 5 to 99
  final String time; // estimated recovery time
  final String urgency; // the message at the top of the plan
  final List<String> steps; // the steps to follow

  RecoveryResult(this.score, this.time, this.urgency, this.steps);
}

class RecoveryCalculator {
  static RecoveryResult calculate({
    required String account,
    required String when,
    required String situation,
    required bool hasPhone,
    required bool hasEmail,
    required bool hasTwoStep,
  }) {
    // 1. Start points: depends on what is happening
    int score;
    if (situation == 'Unknown login alert') {
      score = 90;
    } else if (situation == 'Strange messages were sent') {
      score = 75;
    } else if (situation == "I can't log in") {
      score = 55;
    } else {
      score = 45; // My password was changed
    }

    // 2. Add points for each way the user can still prove it's their account
    if (hasPhone) score += 15;
    if (hasEmail) score += 15;
    if (hasTwoStep) score += 10;

    // 3. Remove points if time has passed
    if (when == 'Today') {
      score -= 5;
    } else if (when == 'This week') {
      score -= 15;
    } else if (when == 'Longer') {
      score -= 25;
    }

    // 4. Keep the score between 5 and 99
    if (score > 99) score = 99;
    if (score < 5) score = 5;

    // 5. Choose the estimated time from the score
    String time;
    if (score >= 80) {
      time = '10-30 minutes';
    } else if (score >= 50) {
      time = '1-3 days';
    } else {
      time = 'A week or more';
    }

    // 6. The message at the top of the plan
    String urgency;
    if (situation == 'Unknown login alert') {
      urgency = 'Someone may know your password. Secure your account now.';
    } else if (situation == 'Strange messages were sent') {
      urgency = 'Someone is using your $account to message your contacts.';
    } else {
      urgency = 'You are locked out. Follow the steps to get back in.';
    }

    List<String> steps = _buildSteps(account, situation, hasPhone, hasEmail);
    return RecoveryResult(score, time, urgency, steps);
  }

  // Chooses the steps that match the user's answers
  static List<String> _buildSteps(
      String account, String situation, bool hasPhone, bool hasEmail) {
    List<String> steps = [];
    bool lockedOut = situation == "I can't log in" ||
        situation == 'My password was changed';

    if (account == 'WhatsApp') {
      if (hasPhone) {
        steps.add('Open WhatsApp and register again with your phone number. '
            'The SMS code logs the other person out.');
      } else {
        steps.add('Ask your mobile provider for a new SIM card with your '
            'number, then register WhatsApp again.');
      }
      steps.add('Never share the 6-digit SMS code with anyone.');
      steps.add('Turn on two-step verification in Settings > Account.');
      steps.add('Check Linked devices and log out any you do not know.');
    } else if (account == 'Instagram') {
      if (lockedOut) {
        if (hasEmail) {
          steps.add('Tap "Forgot password?" on the login screen and reset it '
              'by email.');
        } else if (hasPhone) {
          steps.add('Tap "Forgot password?" on the login screen and reset it '
              'by SMS.');
        } else {
          steps.add('Tap "Need more help?" on the login screen to confirm '
              'your identity.');
        }
      } else {
        steps.add('Change your password now in Settings > Accounts Center.');
      }
      steps.add('Turn on two-factor authentication.');
      steps.add('Log out of devices you do not recognise.');
    } else {
      // Gmail
      if (lockedOut) {
        steps.add('Open the Google account recovery page and follow the '
            'steps.');
        if (hasPhone || hasEmail) {
          steps.add('Use your recovery phone number or email to get a code.');
        }
      } else {
        steps.add('Change your Google password right away.');
      }
      steps.add('Run the Google Security Checkup and remove unknown devices.');
      steps.add('Turn on 2-Step Verification.');
    }

    steps.add('Warn your friends that your account was hacked.');
    return steps;
  }
}

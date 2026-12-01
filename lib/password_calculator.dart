import 'dart:math';

// CALCULATION 2: how long a hacker would need to guess a password.

class PasswordResult {
  final int pool; // how many different characters can be used
  final double combinations; // how many possible passwords exist
  final String timeText; // the time, written for people
  final String level; // WEAK, MEDIUM or STRONG

  PasswordResult(this.pool, this.combinations, this.timeText, this.level);
}

class PasswordCalculator {
  static PasswordResult calculate({
    required int length,
    required bool lower,
    required bool upper,
    required bool numbers,
    required bool symbols,
    required bool proHacker,
  }) {
    // 1. Count the characters the password can use
    int pool = 0;
    if (lower) pool += 26;
    if (upper) pool += 26;
    if (numbers) pool += 10;
    if (symbols) pool += 33;

    // 2. Possible passwords = pool to the power of the length
    //    (a double is used because the numbers get very big)
    double combinations = pow(pool.toDouble(), length).toDouble();

    // 3. Estimated guesses per second
    double guessesPerSecond = proHacker ? 100000000000 : 1000000000;

    // 4. On average the password is found halfway through, so divide by 2
    double seconds = combinations / guessesPerSecond / 2;

    // 5. Strength level
    String level;
    if (seconds < 60 * 60 * 24) {
      level = 'WEAK'; // less than a day
    } else if (seconds < 60 * 60 * 24 * 365 * 100) {
      level = 'MEDIUM'; // less than 100 years
    } else {
      level = 'STRONG';
    }

    return PasswordResult(pool, combinations, formatTime(seconds), level);
  }

  // Turns seconds into minutes, hours, days or years
  static String formatTime(double seconds) {
    const double minute = 60;
    const double hour = 60 * minute;
    const double day = 24 * hour;
    const double year = 365 * day;

    if (seconds < 1) return 'less than a second';
    if (seconds < minute) return '${seconds.round()} seconds';
    if (seconds < hour) return '${(seconds / minute).round()} minutes';
    if (seconds < day) return '${(seconds / hour).round()} hours';
    if (seconds < year) return '${(seconds / day).round()} days';
    return '${formatBig(seconds / year)} years';
  }

  // Writes big numbers in words, for example 2.8 trillion
  static String formatBig(double n) {
    if (n < 1000) return n.round().toString();
    if (n < 1e6) return '${(n / 1e3).toStringAsFixed(1)} thousand';
    if (n < 1e9) return '${(n / 1e6).toStringAsFixed(1)} million';
    if (n < 1e12) return '${(n / 1e9).toStringAsFixed(1)} billion';
    if (n < 1e15) return '${(n / 1e12).toStringAsFixed(1)} trillion';
    return n.toStringAsExponential(1);
  }
}

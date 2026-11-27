import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';

class BmiResultScreen extends StatelessWidget {
  const BmiResultScreen({super.key, required this.bmi});

  final double bmi;

  String get _status {
    if (bmi < 18.5) return 'Below range';
    if (bmi < 25) return 'In a healthy range';
    if (bmi < 30) return 'Above range';
    return 'High range';
  }

  String get _description {
    if (bmi < 18.5) {
      return 'Your result is below the typical range. A healthcare professional can help put it in context.';
    }
    if (bmi < 25) {
      return 'Your result is within the commonly used healthy range. Keep looking after yourself.';
    }
    if (bmi < 30) {
      return 'Your result is above the typical range. Small, sustainable habits can support your wellbeing.';
    }
    return 'Your result is in a higher range. Consider discussing your health with a healthcare professional.';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(gradient: AppTheme.backgroundGradient),
            ),
          ),
          SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 520),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(22, 18, 22, 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          IconButton(
                            tooltip: 'Back to calculator',
                            onPressed: () => Navigator.of(context).pop(),
                            icon: const Icon(Icons.arrow_back_rounded),
                            style: IconButton.styleFrom(
                              foregroundColor: AppTheme.accentDark,
                              backgroundColor: Colors.white.withValues(
                                alpha: 0.56,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'YOUR RESULT',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(letterSpacing: 1.5, fontSize: 13),
                          ),
                        ],
                      ),
                      const Spacer(),
                      GlassCard(
                        padding: const EdgeInsets.fromLTRB(24, 34, 24, 30),
                        borderRadius: 30,
                        child: Column(
                          children: [
                            Container(
                              width: 66,
                              height: 66,
                              decoration: BoxDecoration(
                                color: AppTheme.accent.withValues(alpha: 0.12),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.monitor_weight_outlined,
                                color: AppTheme.accentDark,
                                size: 30,
                              ),
                            ),
                            const SizedBox(height: 22),
                            Text(
                              _status,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: AppTheme.accentDark,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              bmi.toStringAsFixed(1),
                              style: const TextStyle(
                                color: AppTheme.ink,
                                fontSize: 76,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -3,
                                height: 1,
                              ),
                            ),
                            const SizedBox(height: 5),
                            const Text(
                              'BODY MASS INDEX',
                              style: TextStyle(
                                color: AppTheme.mutedInk,
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 1.8,
                              ),
                            ),
                            const SizedBox(height: 23),
                            Container(
                              height: 1,
                              color: AppTheme.accent.withValues(alpha: 0.16),
                            ),
                            const SizedBox(height: 18),
                            Text(
                              _description,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: AppTheme.mutedInk,
                                fontSize: 14,
                                height: 1.55,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Spacer(),
                      SizedBox(
                        height: 56,
                        child: OutlinedButton(
                          onPressed: () => Navigator.of(context).pop(),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppTheme.accentDark,
                            side: BorderSide(
                              color: AppTheme.accent.withValues(alpha: 0.4),
                            ),
                            backgroundColor: Colors.white.withValues(
                              alpha: 0.38,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                          ),
                          child: const Text(
                            'RECALCULATE',
                            style: TextStyle(
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'BMI is a general screening measure, not a diagnosis.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: AppTheme.mutedInk,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

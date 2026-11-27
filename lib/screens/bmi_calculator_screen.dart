import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/glass_card.dart';
import '../widgets/stepper_card.dart';
import 'bmi_result_screen.dart';

class BmiCalculatorScreen extends StatefulWidget {
  const BmiCalculatorScreen({super.key});

  @override
  State<BmiCalculatorScreen> createState() => _BmiCalculatorScreenState();
}

class _BmiCalculatorScreenState extends State<BmiCalculatorScreen> {
  static const _initialHeight = 170.0;
  static const _initialWeight = 65;
  static const _initialAge = 26;

  double _height = _initialHeight;
  int _weight = _initialWeight;
  int _age = _initialAge;
  String? _gender;

  void _reset() {
    setState(() {
      _height = _initialHeight;
      _weight = _initialWeight;
      _age = _initialAge;
      _gender = null;
    });
  }

  void _calculate() {
    final heightInMeters = _height / 100;
    final bmi = _weight / (heightInMeters * heightInMeters);
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (context) => BmiResultScreen(bmi: bmi)),
    );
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
          Positioned(
            top: -90,
            right: -85,
            child: _ambientGlow(size: 240, opacity: 0.2),
          ),
          Positioned(
            bottom: 60,
            left: -110,
            child: _ambientGlow(size: 260, opacity: 0.16),
          ),
          SafeArea(
            child: LayoutBuilder(
              builder: (context, _) {
                return SingleChildScrollView(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 520),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(22, 18, 22, 28),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _buildHeader(),
                            const SizedBox(height: 26),
                            _buildGenderSection(),
                            const SizedBox(height: 16),
                            _buildHeightSection(),
                            const SizedBox(height: 16),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: StepperCard(
                                    title: 'Weight',
                                    value: _weight,
                                    unit: 'kg',
                                    decrementLabel: 'Decrease weight',
                                    incrementLabel: 'Increase weight',
                                    onDecrement: () {
                                      if (_weight > 20) {
                                        setState(() => _weight--);
                                      }
                                    },
                                    onIncrement: () {
                                      if (_weight < 200) {
                                        setState(() => _weight++);
                                      }
                                    },
                                  ),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: StepperCard(
                                    title: 'Age',
                                    value: _age,
                                    unit: 'yrs',
                                    decrementLabel: 'Decrease age',
                                    incrementLabel: 'Increase age',
                                    onDecrement: () {
                                      if (_age > 5) {
                                        setState(() => _age--);
                                      }
                                    },
                                    onIncrement: () {
                                      if (_age < 120) {
                                        setState(() => _age++);
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 24),
                            _buildCalculateButton(),
                            const SizedBox(height: 14),
                            const Text(
                              'Your details stay on your device.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: AppTheme.mutedInk,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text(
                    'BODY BALANCE',
                    style: TextStyle(
                      color: AppTheme.accent,
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.8,
                    ),
                  ),
                  const SizedBox(width: 7),
                  Icon(
                    Icons.auto_awesome_rounded,
                    color: AppTheme.accent.withValues(alpha: 0.8),
                    size: 15,
                  ),
                ],
              ),
              const SizedBox(height: 9),
              Text(
                'Find your\nbalance.',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 7),
              const Text(
                'A simple check-in for your wellbeing.',
                style: TextStyle(color: AppTheme.mutedInk, fontSize: 14),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: _reset,
            borderRadius: BorderRadius.circular(18),
            child: const GlassCard(
              padding: EdgeInsets.all(13),
              borderRadius: 18,
              child: Icon(
                Icons.refresh_rounded,
                color: AppTheme.accentDark,
                size: 21,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGenderSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _SectionLabel(title: 'GENDER', detail: 'Optional'),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _genderCard(title: 'Woman', icon: Icons.female_rounded),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _genderCard(title: 'Man', icon: Icons.male_rounded),
            ),
          ],
        ),
      ],
    );
  }

  Widget _genderCard({required String title, required IconData icon}) {
    final isSelected = _gender == title;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(21),
        onTap: () => setState(() {
          _gender = isSelected ? null : title;
        }),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
          decoration: BoxDecoration(
            color: isSelected
                ? AppTheme.accent.withValues(alpha: 0.2)
                : Colors.white.withValues(alpha: 0.44),
            borderRadius: BorderRadius.circular(21),
            border: Border.all(
              color: isSelected
                  ? AppTheme.accent.withValues(alpha: 0.52)
                  : Colors.white.withValues(alpha: 0.8),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: AppTheme.accentDark.withValues(alpha: 0.05),
                blurRadius: 16,
                offset: const Offset(0, 7),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(icon, color: AppTheme.accentDark, size: 24),
              const SizedBox(width: 10),
              Text(
                title,
                style: const TextStyle(
                  color: AppTheme.ink,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              if (isSelected)
                const Icon(
                  Icons.check_circle_rounded,
                  color: AppTheme.accent,
                  size: 18,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeightSection() {
    return GlassCard(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _SectionLabel(title: 'HEIGHT', detail: 'Centimeters'),
          const SizedBox(height: 11),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                _height.toStringAsFixed(0),
                style: const TextStyle(
                  color: AppTheme.ink,
                  fontSize: 39,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -1.5,
                ),
              ),
              const SizedBox(width: 7),
              const Text(
                'cm',
                style: TextStyle(
                  color: AppTheme.mutedInk,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          Slider(
            min: 120,
            max: 220,
            divisions: 100,
            value: _height,
            onChanged: (value) => setState(() => _height = value),
          ),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('120 cm', style: _rangeLabelStyle),
              Text('220 cm', style: _rangeLabelStyle),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCalculateButton() {
    return SizedBox(
      height: 58,
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
            colors: [AppTheme.accentDark, AppTheme.accent],
          ),
          borderRadius: BorderRadius.circular(19),
          boxShadow: [
            BoxShadow(
              color: AppTheme.accentDark.withValues(alpha: 0.22),
              blurRadius: 20,
              offset: const Offset(0, 9),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: _calculate,
            borderRadius: BorderRadius.circular(19),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Calculate my BMI',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.2,
                  ),
                ),
                SizedBox(width: 10),
                Icon(
                  Icons.arrow_forward_rounded,
                  color: Colors.white,
                  size: 19,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _ambientGlow({required double size, required double opacity}) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppTheme.accentLight.withValues(alpha: opacity),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.title, required this.detail});

  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: AppTheme.ink,
            fontSize: 12,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.1,
          ),
        ),
        Text(
          detail,
          style: const TextStyle(color: AppTheme.mutedInk, fontSize: 12),
        ),
      ],
    );
  }
}

const _rangeLabelStyle = TextStyle(
  color: AppTheme.mutedInk,
  fontSize: 11,
  fontWeight: FontWeight.w500,
);

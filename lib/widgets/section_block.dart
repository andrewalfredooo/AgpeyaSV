// lib/widgets/section_block.dart
import 'package:flutter/material.dart';
import '../data/prayer_data.dart';
import '../theme/app_theme.dart';

class SectionBlock extends StatelessWidget {
  final PrayerSection section;
  final double fontSize;
  final bool dark;

  const SectionBlock({
    super.key,
    required this.section,
    required this.fontSize,
    required this.dark,
  });

  @override
  Widget build(BuildContext context) {
    return switch (section.type) {
      SectionType.prayerTitle => _PrayerTitleBlock(text: section.text, dark: dark),
      SectionType.subtitle    => _SubtitleBlock(text: section.text, dark: dark),
      SectionType.body        => _BodyBlock(text: section.text, fontSize: fontSize, dark: dark),
      SectionType.response    => _ResponseBlock(text: section.text, fontSize: fontSize, dark: dark),
      SectionType.greek       => _GreekBlock(text: section.text, fontSize: fontSize, dark: dark),
      SectionType.halleluja   => _HallelujaBlock(text: section.text, dark: dark),
    };
  }
}

// ── Prayer title ──────────────────────────────────────────────────────────────
class _PrayerTitleBlock extends StatelessWidget {
  final String text;
  final bool dark;
  const _PrayerTitleBlock({required this.text, required this.dark});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 32),
      child: Column(
        children: [
          Text('☩', style: const TextStyle(fontSize: 30, color: AppColors.gold)),
          const SizedBox(height: 12),
          Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Georgia',
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: dark ? AppColors.darkText : AppColors.lightText,
              height: 1.35,
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 20),
          Row(children: [
            Expanded(child: Divider(color: (dark ? AppColors.darkDim : AppColors.lightDim).withOpacity(0.3))),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Text('✦', style: TextStyle(color: AppColors.gold, fontSize: 13)),
            ),
            Expanded(child: Divider(color: (dark ? AppColors.darkDim : AppColors.lightDim).withOpacity(0.3))),
          ]),
        ],
      ),
    );
  }
}

// ── Section subtitle ──────────────────────────────────────────────────────────
class _SubtitleBlock extends StatelessWidget {
  final String text;
  final bool dark;
  const _SubtitleBlock({required this.text, required this.dark});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 28, bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            text.toUpperCase(),
            style: TextStyle(
              fontFamily: 'Georgia',
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 2.5,
              color: dark ? AppColors.darkAccent : AppColors.lightAccent,
            ),
          ),
          const SizedBox(height: 5),
          Container(
            width: 36,
            height: 1.5,
            color: dark ? AppColors.darkAccent : AppColors.lightAccent,
          ),
        ],
      ),
    );
  }
}

// ── Body paragraph ────────────────────────────────────────────────────────────
class _BodyBlock extends StatelessWidget {
  final String text;
  final double fontSize;
  final bool dark;
  const _BodyBlock({required this.text, required this.fontSize, required this.dark});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: 'Georgia',
          fontSize: fontSize,
          fontWeight: FontWeight.w400,
          color: dark ? AppColors.darkText : AppColors.lightText,
          height: 1.78,
          letterSpacing: 0.15,
        ),
      ),
    );
  }
}

// ── Response / antiphon ───────────────────────────────────────────────────────
class _ResponseBlock extends StatelessWidget {
  final String text;
  final double fontSize;
  final bool dark;
  const _ResponseBlock({required this.text, required this.fontSize, required this.dark});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.fromLTRB(14, 11, 12, 11),
      decoration: BoxDecoration(
        color: dark ? AppColors.darkSoft : AppColors.lightSoft,
        border: Border(
          left: BorderSide(
            color: dark ? AppColors.darkAccent : AppColors.lightAccent,
            width: 3,
          ),
        ),
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(8),
          bottomRight: Radius.circular(8),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: 'Georgia',
          fontSize: fontSize,
          fontStyle: FontStyle.italic,
          fontWeight: FontWeight.w600,
          color: dark ? AppColors.darkAccent : AppColors.lightAccent,
          height: 1.65,
          letterSpacing: 0.1,
        ),
      ),
    );
  }
}

// ── Greek / Coptic phrase ─────────────────────────────────────────────────────
class _GreekBlock extends StatelessWidget {
  final String text;
  final double fontSize;
  final bool dark;
  const _GreekBlock({required this.text, required this.fontSize, required this.dark});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: 'Georgia',
          fontSize: fontSize * 0.9,
          fontStyle: FontStyle.italic,
          color: AppColors.greek,
          height: 1.6,
          letterSpacing: 0.1,
        ),
      ),
    );
  }
}

// ── Halleluja ─────────────────────────────────────────────────────────────────
class _HallelujaBlock extends StatelessWidget {
  final String text;
  final bool dark;
  const _HallelujaBlock({required this.text, required this.dark});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Center(
        child: Text(
          '— ${text.toUpperCase()} —',
          style: const TextStyle(
            fontFamily: 'Georgia',
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: AppColors.gold,
            letterSpacing: 4,
          ),
        ),
      ),
    );
  }
}

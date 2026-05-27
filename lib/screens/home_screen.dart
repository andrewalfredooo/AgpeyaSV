// lib/screens/home_screen.dart
//
// LANDSCAPE SUPPORT:
// Uses OrientationBuilder to switch between:
//   Portrait  → single-column ListView (original layout)
//   Landscape → Row: left panel (greeting + title) | right panel (prayer grid 2-col)
//
// The _PrayerCard is shared between both layouts.

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/app_settings_provider.dart';
import '../data/prayer_data.dart';
import '../theme/app_theme.dart';
import 'prayer_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<AppSettingsProvider>();
    final dark = settings.darkMode;

    return Scaffold(
      backgroundColor: dark ? AppColors.darkBg : AppColors.lightBg,
      appBar: AppBar(
        toolbarHeight: 64,
        title: Column(children: [
          Text(
            'AGPEYA',
            style: TextStyle(
              fontFamily: 'Georgia',
              fontSize: 20,
              fontWeight: FontWeight.w700,
              letterSpacing: 4,
              color: dark ? AppColors.darkText : AppColors.lightText,
            ),
          ),
          Text(
            'Koptisk Bönebok',
            style: TextStyle(
              fontFamily: 'Georgia',
              fontSize: 11,
              fontStyle: FontStyle.italic,
              letterSpacing: 1.5,
              color: dark ? AppColors.darkDim : AppColors.lightDim,
            ),
          ),
        ]),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            tooltip: 'Inställningar',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingsScreen()),
            ),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: SafeArea(
        child: OrientationBuilder(
          builder: (context, orientation) {
            return orientation == Orientation.portrait
                ? _PortraitLayout(dark: dark)
                : _LandscapeLayout(dark: dark);
          },
        ),
      ),
    );
  }
}

// ── Portrait: single-column list ──────────────────────────────────────────────
class _PortraitLayout extends StatelessWidget {
  final bool dark;
  const _PortraitLayout({required this.dark});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      children: [
        _GreetingHeader(dark: dark),
        const SizedBox(height: 20),
        ...allPrayers.map(
          (prayer) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _PrayerCard(prayer: prayer, dark: dark, compact: false),
          ),
        ),
        const SizedBox(height: 20),
        _Footer(dark: dark),
        const SizedBox(height: 16),
      ],
    );
  }
}

// ── Landscape: side-by-side panel layout ──────────────────────────────────────
class _LandscapeLayout extends StatelessWidget {
  final bool dark;
  const _LandscapeLayout({required this.dark});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Left panel — greeting / branding
        Container(
          width: 220,
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: dark ? AppColors.darkSurface : AppColors.lightSurface,
            border: Border(
              right: BorderSide(
                color: dark ? AppColors.darkBorder : AppColors.lightBorder,
              ),
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('☩', style: TextStyle(fontSize: 36, color: AppColors.gold)),
              const SizedBox(height: 16),
              Text(
                _greeting,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Georgia',
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: dark ? AppColors.darkText : AppColors.lightText,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Välj ett bönpass\nför att börja',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Georgia',
                  fontSize: 12,
                  fontStyle: FontStyle.italic,
                  height: 1.5,
                  color: dark ? AppColors.darkDim : AppColors.lightDim,
                ),
              ),
              const SizedBox(height: 28),
              _Footer(dark: dark),
            ],
          ),
        ),

        // Right panel — 2-column prayer grid
        Expanded(
          child: GridView.count(
            crossAxisCount: 2,
            padding: const EdgeInsets.all(16),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 2.6,
            children: allPrayers
                .map((p) => _PrayerCard(prayer: p, dark: dark, compact: true))
                .toList(),
          ),
        ),
      ],
    );
  }

  String get _greeting {
    final h = DateTime.now().hour;
    if (h < 12) return 'God morgon';
    if (h < 17) return 'God eftermiddag';
    return 'God kväll';
  }
}

// ── Greeting header (portrait only) ──────────────────────────────────────────
class _GreetingHeader extends StatelessWidget {
  final bool dark;
  const _GreetingHeader({required this.dark});

  String get _greeting {
    final h = DateTime.now().hour;
    if (h < 12) return 'God morgon';
    if (h < 17) return 'God eftermiddag';
    return 'God kväll';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: dark ? AppColors.darkSoft : AppColors.lightSoft,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: dark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
      child: Row(children: [
        const Text('☩', style: TextStyle(fontSize: 24, color: AppColors.gold)),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(
              _greeting,
              style: TextStyle(
                fontFamily: 'Georgia',
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: dark ? AppColors.darkText : AppColors.lightText,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              'Välj ett bönpass för att börja',
              style: TextStyle(
                fontFamily: 'Georgia',
                fontSize: 12,
                fontStyle: FontStyle.italic,
                color: dark ? AppColors.darkDim : AppColors.lightDim,
              ),
            ),
          ]),
        ),
      ]),
    );
  }
}

// ── Footer ────────────────────────────────────────────────────────────────────
class _Footer extends StatelessWidget {
  final bool dark;
  const _Footer({required this.dark});

  @override
  Widget build(BuildContext context) => Text(
        '✦  Kyrie Eleison  ✦',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: 'Georgia',
          fontSize: 11,
          fontStyle: FontStyle.italic,
          letterSpacing: 2,
          color: dark ? AppColors.darkDim : AppColors.lightDim,
        ),
      );
}

// ── Prayer card — works in both portrait (full) and landscape (compact) ───────
class _PrayerCard extends StatelessWidget {
  final Prayer prayer;
  final bool dark;
  final bool compact; // true in landscape grid

  const _PrayerCard({
    required this.prayer,
    required this.dark,
    required this.compact,
  });

  IconData get _icon => switch (prayer.id) {
        'morgon' => Icons.wb_sunny_outlined,
        'tredje' => Icons.light_mode_outlined,
        'elfte'  => Icons.wb_twilight_outlined,
        'natt'   => Icons.nights_stay_outlined,
        _        => Icons.book_outlined,
      };

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => PrayerScreen(prayer: prayer)),
        ),
        child: Container(
          padding: EdgeInsets.all(compact ? 12 : 16),
          decoration: BoxDecoration(
            color: dark ? AppColors.darkSurface : AppColors.lightSurface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: dark ? AppColors.darkBorder : AppColors.lightBorder),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(dark ? 0.22 : 0.05),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(children: [
            Container(
              width: compact ? 38 : 48,
              height: compact ? 38 : 48,
              decoration: BoxDecoration(
                color: dark ? AppColors.darkSoft : AppColors.lightSoft,
                shape: BoxShape.circle,
                border: Border.all(
                  color: dark ? AppColors.darkAccent : AppColors.lightAccent,
                  width: 1.5,
                ),
              ),
              child: Icon(
                _icon,
                size: compact ? 18 : 22,
                color: dark ? AppColors.darkAccent : AppColors.lightAccent,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    prayer.title,
                    style: TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: compact ? 14 : 16,
                      fontWeight: FontWeight.w700,
                      color: dark ? AppColors.darkText : AppColors.lightText,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    compact ? prayer.timeLabel : prayer.subtitle,
                    style: TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: 11,
                      fontStyle: FontStyle.italic,
                      color: dark ? AppColors.darkDim : AppColors.lightDim,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 12,
              color: dark ? AppColors.darkDim : AppColors.lightDim,
            ),
          ]),
        ),
      ),
    );
  }
}

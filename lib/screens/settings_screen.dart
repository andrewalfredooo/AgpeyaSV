// lib/screens/settings_screen.dart
//
// Three font controls:
//   • Reading text size  (12–32 pt) — affects PrayerScreen
//   • Slideshow text size (18–48 pt) — affects SlideshowScreen
//   • Dark / Light mode toggle
//
// LANDSCAPE: two-column layout

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_settings_provider.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings    = context.watch<AppSettingsProvider>();
    final dark        = settings.darkMode;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return Scaffold(
      backgroundColor: dark ? AppColors.darkBg : AppColors.lightBg,
      appBar: AppBar(
        backgroundColor: dark ? AppColors.darkBg : AppColors.lightBg,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Inställningar',
            style: TextStyle(
              fontFamily: 'Georgia', fontSize: 17, fontWeight: FontWeight.w700,
              color: dark ? AppColors.darkText : AppColors.lightText,
            )),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Divider(height: 1, thickness: 1,
              color: dark ? AppColors.darkBorder : AppColors.lightBorder),
        ),
      ),
      body: SafeArea(
        child: isLandscape
            ? _LandscapeSettings(settings: settings, dark: dark)
            : _PortraitSettings(settings: settings, dark: dark),
      ),
    );
  }
}

// ── Portrait ──────────────────────────────────────────────────────────────────
class _PortraitSettings extends StatelessWidget {
  final AppSettingsProvider settings;
  final bool dark;
  const _PortraitSettings({required this.settings, required this.dark});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      children: [
        _SH(label: 'LÄSTEXT', dark: dark),
        const SizedBox(height: 10),
        _ReadingFontCard(settings: settings, dark: dark),
        const SizedBox(height: 22),
        _SH(label: 'BILDSPELSTEXTSTORLEK', dark: dark),
        const SizedBox(height: 10),
        _SlideshowFontCard(settings: settings, dark: dark),
        const SizedBox(height: 22),
        _SH(label: 'UTSEENDE', dark: dark),
        const SizedBox(height: 10),
        _AppearanceCard(settings: settings, dark: dark),
        const SizedBox(height: 22),
        _SH(label: 'BILDSPELSLÄGE', dark: dark),
        const SizedBox(height: 10),
        _SlideshowInfoCard(dark: dark),
        const SizedBox(height: 22),
        _SH(label: 'OM APPEN', dark: dark),
        const SizedBox(height: 10),
        _AppInfoCard(dark: dark),
        const SizedBox(height: 28),
        _Footer(dark: dark),
        const SizedBox(height: 20),
      ],
    );
  }
}

// ── Landscape ─────────────────────────────────────────────────────────────────
class _LandscapeSettings extends StatelessWidget {
  final AppSettingsProvider settings;
  final bool dark;
  const _LandscapeSettings({required this.settings, required this.dark});

  @override
  Widget build(BuildContext context) {
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      // Left column: both font size controls
      Expanded(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 10, 20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _SH(label: 'LÄSTEXT', dark: dark),
            const SizedBox(height: 10),
            _ReadingFontCard(settings: settings, dark: dark),
            const SizedBox(height: 18),
            _SH(label: 'BILDSPELSTEXTSTORLEK', dark: dark),
            const SizedBox(height: 10),
            _SlideshowFontCard(settings: settings, dark: dark),
          ]),
        ),
      ),
      // Right column: appearance + info
      Expanded(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(10, 20, 20, 20),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            _SH(label: 'UTSEENDE', dark: dark),
            const SizedBox(height: 10),
            _AppearanceCard(settings: settings, dark: dark),
            const SizedBox(height: 18),
            _SH(label: 'BILDSPELSLÄGE', dark: dark),
            const SizedBox(height: 10),
            _SlideshowInfoCard(dark: dark),
            const SizedBox(height: 18),
            _SH(label: 'OM APPEN', dark: dark),
            const SizedBox(height: 10),
            _AppInfoCard(dark: dark),
            const SizedBox(height: 18),
            _Footer(dark: dark),
          ]),
        ),
      ),
    ]);
  }
}

// ── Reading font card ─────────────────────────────────────────────────────────
class _ReadingFontCard extends StatelessWidget {
  final AppSettingsProvider settings;
  final bool dark;
  const _ReadingFontCard({required this.settings, required this.dark});

  @override
  Widget build(BuildContext context) {
    return _Card(dark: dark, child: Column(children: [
      // Live preview
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: dark ? AppColors.darkSoft : AppColors.lightSoft,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          'Herren är min herde, ingenting skall fattas mig.',
          style: TextStyle(
            fontFamily: 'Georgia', fontSize: settings.fontSize,
            height: 1.7,
            color: dark ? AppColors.darkText : AppColors.lightText,
          ),
        ),
      ),
      const SizedBox(height: 14),
      _SliderRow(
        value:       settings.fontSize,
        min:         AppSettingsProvider.minFontSize,
        max:         AppSettingsProvider.maxFontSize,
        onChanged:   settings.setFontSize,
        onDecrease:  settings.decreaseFontSize,
        onIncrease:  settings.increaseFontSize,
        canDecrease: settings.fontSize > AppSettingsProvider.minFontSize,
        canIncrease: settings.fontSize < AppSettingsProvider.maxFontSize,
        dark:        dark,
      ),
      Text('${settings.fontSize.round()} pt',
          style: TextStyle(fontFamily: 'Georgia', fontSize: 11,
              color: dark ? AppColors.darkDim : AppColors.lightDim)),
      const SizedBox(height: 4),
      TextButton(
        onPressed: () =>
            settings.setFontSize(AppSettingsProvider.defaultFontSize),
        child: Text(
          'Återställ (${AppSettingsProvider.defaultFontSize.round()} pt)',
          style: TextStyle(fontFamily: 'Georgia', fontSize: 11,
              color: dark ? AppColors.darkAccent : AppColors.lightAccent),
        ),
      ),
    ]));
  }
}

// ── Slideshow font card ───────────────────────────────────────────────────────
class _SlideshowFontCard extends StatelessWidget {
  final AppSettingsProvider settings;
  final bool dark;
  const _SlideshowFontCard({required this.settings, required this.dark});

  @override
  Widget build(BuildContext context) {
    final sf = settings.slideshowFontSize;

    return _Card(dark: dark, child: Column(children: [
      // Live preview showing how slide text looks at current size
      Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: dark ? AppColors.darkSurface : AppColors.lightBg,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
              color: dark ? AppColors.darkBorder : AppColors.lightBorder),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Mini badge
          Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
            decoration: BoxDecoration(
              color: dark ? AppColors.darkSoft : AppColors.lightSoft,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text('PSALM 23',
                style: TextStyle(
                  fontFamily: 'Georgia',
                  fontSize: (sf * 0.38).clamp(9.0, 14.0),
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                  color: dark ? AppColors.darkAccent : AppColors.lightAccent,
                )),
          ),
          Text(
            'Herren är min herde, ingenting skall fattas mig.',
            style: TextStyle(
              fontFamily: 'Georgia',
              fontSize: sf.clamp(14.0, 36.0), // clamp so preview fits card
              height: 1.6,
              color: dark ? AppColors.darkText : AppColors.lightText,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ]),
      ),
      const SizedBox(height: 14),

      // Projector icon hint
      Row(children: [
        Icon(Icons.tv_rounded, size: 16,
            color: dark ? AppColors.darkDim : AppColors.lightDim),
        const SizedBox(width: 6),
        Text('Visas i bildspels- och projektorläge',
            style: TextStyle(
              fontFamily: 'Georgia', fontSize: 11, fontStyle: FontStyle.italic,
              color: dark ? AppColors.darkDim : AppColors.lightDim,
            )),
      ]),
      const SizedBox(height: 10),

      _SliderRow(
        value:       sf,
        min:         AppSettingsProvider.minSlideFontSize,
        max:         AppSettingsProvider.maxSlideFontSize,
        divisions:   (AppSettingsProvider.maxSlideFontSize -
                      AppSettingsProvider.minSlideFontSize).round() ~/ 2,
        onChanged:   settings.setSlideshowFontSize,
        onDecrease:  settings.decreaseSlideshowFontSize,
        onIncrease:  settings.increaseSlideshowFontSize,
        canDecrease: sf > AppSettingsProvider.minSlideFontSize,
        canIncrease: sf < AppSettingsProvider.maxSlideFontSize,
        dark:        dark,
      ),
      Text('${sf.round()} pt',
          style: TextStyle(fontFamily: 'Georgia', fontSize: 11,
              color: dark ? AppColors.darkDim : AppColors.lightDim)),
      const SizedBox(height: 4),
      TextButton(
        onPressed: () => settings
            .setSlideshowFontSize(AppSettingsProvider.defaultSlideFontSize),
        child: Text(
          'Återställ (${AppSettingsProvider.defaultSlideFontSize.round()} pt)',
          style: TextStyle(fontFamily: 'Georgia', fontSize: 11,
              color: dark ? AppColors.darkAccent : AppColors.lightAccent),
        ),
      ),
    ]));
  }
}

// ── Appearance card ───────────────────────────────────────────────────────────
class _AppearanceCard extends StatelessWidget {
  final AppSettingsProvider settings;
  final bool dark;
  const _AppearanceCard({required this.settings, required this.dark});

  @override
  Widget build(BuildContext context) {
    return _Card(dark: dark, child: Row(children: [
      Icon(Icons.dark_mode_outlined, size: 22,
          color: dark ? AppColors.darkAccent : AppColors.lightAccent),
      const SizedBox(width: 14),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Mörkt läge',
            style: TextStyle(fontFamily: 'Georgia', fontSize: 14,
                fontWeight: FontWeight.w600,
                color: dark ? AppColors.darkText : AppColors.lightText)),
        Text('Skonsamt för ögonen i svagt ljus',
            style: TextStyle(fontFamily: 'Georgia', fontSize: 11,
                fontStyle: FontStyle.italic,
                color: dark ? AppColors.darkDim : AppColors.lightDim)),
      ])),
      Switch(value: settings.darkMode, onChanged: (_) => settings.toggleTheme()),
    ]));
  }
}

// ── Slideshow info card ───────────────────────────────────────────────────────
class _SlideshowInfoCard extends StatelessWidget {
  final bool dark;
  const _SlideshowInfoCard({required this.dark});

  @override
  Widget build(BuildContext context) {
    return _Card(dark: dark, child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.present_to_all_rounded, size: 24,
            color: dark ? AppColors.darkAccent : AppColors.lightAccent),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Aktivera via bönskärmen',
              style: TextStyle(fontFamily: 'Georgia', fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: dark ? AppColors.darkText : AppColors.lightText)),
          const SizedBox(height: 3),
          Text(
            'Tryck "Bildspel" på en bönskärm. Automatiski 16:9 för projektor/TV. Svep vänster för sektionsnavigation.',
            style: TextStyle(fontFamily: 'Georgia', fontSize: 11,
                fontStyle: FontStyle.italic, height: 1.5,
                color: dark ? AppColors.darkDim : AppColors.lightDim),
          ),
        ])),
      ],
    ));
  }
}

// ── App info card ─────────────────────────────────────────────────────────────
class _AppInfoCard extends StatelessWidget {
  final bool dark;
  const _AppInfoCard({required this.dark});

  @override
  Widget build(BuildContext context) {
    return _Card(dark: dark, child: Column(children: [
      _IR(label: 'App',       value: 'Agpeya',          dark: dark),
      _Div(dark: dark),
      _IR(label: 'Språk',     value: 'Svenska',         dark: dark),
      _Div(dark: dark),
      _IR(label: 'Tradition', value: 'Koptisk Ortodox', dark: dark),
      _Div(dark: dark),
      _IR(label: 'Version',   value: '1.0.0',           dark: dark),
    ]));
  }
}

// ── Reusable slider row ───────────────────────────────────────────────────────
class _SliderRow extends StatelessWidget {
  final double value, min, max;
  final int? divisions;
  final ValueChanged<double> onChanged;
  final VoidCallback onDecrease, onIncrease;
  final bool canDecrease, canIncrease, dark;

  const _SliderRow({
    required this.value,
    required this.min,
    required this.max,
    this.divisions,
    required this.onChanged,
    required this.onDecrease,
    required this.onIncrease,
    required this.canDecrease,
    required this.canIncrease,
    required this.dark,
  });

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      _Btn(icon: Icons.text_decrease, onTap: onDecrease,
          enabled: canDecrease, dark: dark),
      const SizedBox(width: 4),
      Expanded(
        child: Slider(
          value: value, min: min, max: max,
          divisions: divisions ??
              ((max - min) * 2).round(),
          onChanged: onChanged,
        ),
      ),
      const SizedBox(width: 4),
      _Btn(icon: Icons.text_increase, onTap: onIncrease,
          enabled: canIncrease, dark: dark),
    ]);
  }
}

// ── Primitives ────────────────────────────────────────────────────────────────
class _SH extends StatelessWidget {
  final String label; final bool dark;
  const _SH({required this.label, required this.dark});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(left: 4, bottom: 2),
    child: Text(label, style: TextStyle(
      fontFamily: 'Georgia', fontSize: 9, fontWeight: FontWeight.w700,
      letterSpacing: 2,
      color: dark ? AppColors.darkAccent : AppColors.lightAccent,
    )),
  );
}

class _Card extends StatelessWidget {
  final Widget child; final bool dark;
  const _Card({required this.child, required this.dark});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: dark ? AppColors.darkSurface : AppColors.lightSurface,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: dark ? AppColors.darkBorder : AppColors.lightBorder),
      boxShadow: [BoxShadow(
        color: Colors.black.withOpacity(dark ? 0.18 : 0.04),
        blurRadius: 8, offset: const Offset(0, 3),
      )],
    ),
    child: child,
  );
}

class _Btn extends StatelessWidget {
  final IconData icon; final VoidCallback onTap;
  final bool enabled, dark;
  const _Btn({required this.icon, required this.onTap,
      required this.enabled, required this.dark});
  @override
  Widget build(BuildContext context) {
    final color = enabled
        ? (dark ? AppColors.darkAccent : AppColors.lightAccent)
        : (dark ? AppColors.darkBorder : AppColors.lightBorder);
    return InkWell(
      borderRadius: BorderRadius.circular(30),
      onTap: enabled ? onTap : null,
      child: Container(
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 1.5)),
        child: Icon(icon, size: 16, color: color),
      ),
    );
  }
}

class _IR extends StatelessWidget {
  final String label, value; final bool dark;
  const _IR({required this.label, required this.value, required this.dark});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 9),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: TextStyle(fontFamily: 'Georgia', fontSize: 13,
          color: dark ? AppColors.darkDim : AppColors.lightDim)),
      Text(value, style: TextStyle(fontFamily: 'Georgia', fontSize: 13,
          fontWeight: FontWeight.w600,
          color: dark ? AppColors.darkText : AppColors.lightText)),
    ]),
  );
}

class _Div extends StatelessWidget {
  final bool dark;
  const _Div({required this.dark});
  @override
  Widget build(BuildContext context) => Divider(height: 1, thickness: 1,
      color: dark ? AppColors.darkBorder : AppColors.lightBorder);
}

class _Footer extends StatelessWidget {
  final bool dark;
  const _Footer({required this.dark});
  @override
  Widget build(BuildContext context) => Center(
    child: Text('☩  Kyrie Eleison  ☩', style: TextStyle(
      fontFamily: 'Georgia', fontSize: 11, fontStyle: FontStyle.italic,
      letterSpacing: 2,
      color: dark ? AppColors.darkDim : AppColors.lightDim,
    )),
  );
}

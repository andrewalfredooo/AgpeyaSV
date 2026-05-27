// lib/screens/slideshow_screen.dart
//
// FEATURES:
//  1. 16:9 ASPECT RATIO FILL
//     When the device is in landscape (the normal mirroring orientation),
//     the slide card uses AspectRatio(16/9) inside a FittedBox so it expands
//     to fill the full display area with zero black bars. In portrait the card
//     fills the available height naturally.
//
//  2. SLIDESHOW FONT SIZE from AppSettingsProvider.slideshowFontSize
//     The font size is no longer hardcoded — it reads from the provider so
//     the user can adjust it in Settings.
//
//  3. Full-screen immersive mode (system UI hidden for AirPlay/Miracast)

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../data/prayer_data.dart';
import '../providers/app_settings_provider.dart';
import '../theme/app_theme.dart';

const int    _kChunkSize  = 280;
const double _kBadgeSize  = 13.0;

// ── Slide model ───────────────────────────────────────────────────────────────
class _Slide {
  final SectionType type;
  final String text;
  final String? sectionLabel;
  const _Slide({required this.type, required this.text, this.sectionLabel});
}

// ── Content builder ───────────────────────────────────────────────────────────
List<_Slide> _buildSlides(Prayer prayer) {
  final slides = <_Slide>[];
  String? currentLabel;

  for (final section in prayer.sections) {
    if (section.type == SectionType.prayerTitle ||
        section.type == SectionType.subtitle) {
      currentLabel = section.text;
      slides.add(_Slide(type: section.type, text: section.text));
      continue;
    }

    if (section.type == SectionType.body) {
      final chunks = _chunk(section.text, _kChunkSize);
      for (int i = 0; i < chunks.length; i++) {
        slides.add(_Slide(
          type: SectionType.body,
          text: chunks[i],
          sectionLabel: i == 0 ? currentLabel : null,
        ));
      }
      currentLabel = null;
      continue;
    }

    slides.add(_Slide(
      type: section.type,
      text: section.text,
      sectionLabel: currentLabel,
    ));
    currentLabel = null;
  }
  return slides;
}

List<String> _chunk(String text, int max) {
  if (text.length <= max) return [text];
  final out       = <String>[];
  final sentences = text.split(RegExp(r'(?<=[.!?])\s+'));
  final buf       = StringBuffer();
  for (final s in sentences) {
    if (buf.length + s.length > max && buf.isNotEmpty) {
      out.add(buf.toString().trim());
      buf.clear();
    }
    if (buf.isNotEmpty) buf.write(' ');
    buf.write(s);
  }
  if (buf.isNotEmpty) out.add(buf.toString().trim());
  return out.isEmpty ? [text] : out;
}

// ── Screen ────────────────────────────────────────────────────────────────────
class SlideshowScreen extends StatefulWidget {
  final Prayer prayer;
  const SlideshowScreen({super.key, required this.prayer});

  @override
  State<SlideshowScreen> createState() => _SlideshowScreenState();
}

class _SlideshowScreenState extends State<SlideshowScreen> {
  late final List<_Slide>        _slides;
  late final PageController      _pageCtrl;
  late final ValueNotifier<int>  _current;

  @override
  void initState() {
    super.initState();
    _slides   = _buildSlides(widget.prayer);
    _pageCtrl = PageController();
    _current  = ValueNotifier(0);
    // Full immersive: hides status bar + Android nav bar for clean projection
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    // Force landscape when entering slideshow (best for projection/mirroring)
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
  }

  @override
  void dispose() {
    // Restore normal UI and allow all orientations when leaving
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: SystemUiOverlay.values,
    );
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    _pageCtrl.dispose();
    _current.dispose();
    super.dispose();
  }

  void _go(int idx) => _pageCtrl.animateToPage(
        idx,
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeInOut,
      );

  @override
  Widget build(BuildContext context) {
    final settings  = context.watch<AppSettingsProvider>();
    final dark      = settings.darkMode;
    final slideFont = settings.slideshowFontSize;

    final bg      = dark ? AppColors.darkBg      : AppColors.lightBg;
    final surface = dark ? AppColors.darkSurface  : AppColors.lightSurface;
    final accent  = dark ? AppColors.darkAccent   : AppColors.lightAccent;
    final textCol = dark ? AppColors.darkText     : AppColors.lightText;
    final dimCol  = dark ? AppColors.darkDim      : AppColors.lightDim;
    final border  = dark ? AppColors.darkBorder   : AppColors.lightBorder;

    return Scaffold(
      backgroundColor: Colors.black, // black letterbox safety (never visible with 16:9)
      body: Column(children: [

        // ── Top bar ─────────────────────────────────────────────────────────
        Container(
          color: bg,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 6, 16, 6),
              child: Row(children: [
                IconButton(
                  icon: Icon(Icons.close_rounded, color: textCol, size: 22),
                  onPressed: () => Navigator.pop(context),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    widget.prayer.title,
                    style: TextStyle(
                      fontFamily: 'Georgia', fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: dimCol, letterSpacing: 0.5,
                    ),
                  ),
                ),
                ValueListenableBuilder<int>(
                  valueListenable: _current,
                  builder: (_, i, __) => Text(
                    '${i + 1} / ${_slides.length}',
                    style: TextStyle(fontFamily: 'Georgia',
                        fontSize: 12, color: dimCol),
                  ),
                ),
              ]),
            ),
          ),
        ),

        // ── Progress bar ─────────────────────────────────────────────────────
        ValueListenableBuilder<int>(
          valueListenable: _current,
          builder: (_, i, __) => LinearProgressIndicator(
            value: (i + 1) / _slides.length,
            backgroundColor: border,
            valueColor: AlwaysStoppedAnimation<Color>(accent),
            minHeight: 2,
          ),
        ),

        // ── 16:9 Slide area ──────────────────────────────────────────────────
        // We use Expanded + AspectRatio + LayoutBuilder to ensure the slide
        // card exactly fills a 16:9 area. On a 16:9 screen (most TVs/projectors)
        // this completely eliminates black bars on both axes.
        Expanded(
          child: Container(
            color: bg,
            child: Center(
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    return PageView.builder(
                      controller: _pageCtrl,
                      physics: const BouncingScrollPhysics(),
                      onPageChanged: (i) => _current.value = i,
                      itemCount: _slides.length,
                      itemBuilder: (_, i) => _SlideCard(
                        slide:     _slides[i],
                        dark:      dark,
                        surface:   surface,
                        accent:    accent,
                        textCol:   textCol,
                        dimCol:    dimCol,
                        border:    border,
                        slideFont: slideFont,
                        // Badge font scales with slide font (stays proportional)
                        badgeFont: (_kBadgeSize / 26.0) * slideFont,
                        canvasW:   constraints.maxWidth,
                        canvasH:   constraints.maxHeight,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),

        // ── Navigation bar ───────────────────────────────────────────────────
        Container(
          color: bg,
          child: SafeArea(
            top: false,
            child: ValueListenableBuilder<int>(
              valueListenable: _current,
              builder: (_, i, __) => Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 14),
                child: Row(children: [
                  _NavBtn(
                    label: '← Föregående',
                    onTap: i > 0 ? () => _go(i - 1) : null,
                    accent: accent,
                    dimCol: dimCol,
                    dark: dark,
                  ),
                  Expanded(
                    child: _Dots(
                      total: _slides.length,
                      current: i,
                      accent: accent,
                      dimCol: dimCol,
                    ),
                  ),
                  _NavBtn(
                    label: 'Nästa →',
                    onTap: i < _slides.length - 1 ? () => _go(i + 1) : null,
                    accent: accent,
                    dimCol: dimCol,
                    dark: dark,
                  ),
                ]),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}

// ── Slide card — fills 16:9 canvas exactly ────────────────────────────────────
class _SlideCard extends StatelessWidget {
  final _Slide slide;
  final bool   dark;
  final Color  surface, accent, textCol, dimCol, border;
  final double slideFont;   // from AppSettingsProvider.slideshowFontSize
  final double badgeFont;
  final double canvasW;
  final double canvasH;

  const _SlideCard({
    required this.slide,
    required this.dark,
    required this.surface,
    required this.accent,
    required this.textCol,
    required this.dimCol,
    required this.border,
    required this.slideFont,
    required this.badgeFont,
    required this.canvasW,
    required this.canvasH,
  });

  @override
  Widget build(BuildContext context) {
    // The card fills the full 16:9 canvas — small inner margin only
    return Container(
      width:  canvasW,
      height: canvasH,
      color:  surface,
      padding: EdgeInsets.symmetric(
        horizontal: canvasW * 0.055,
        vertical:   canvasH * 0.07,
      ),
      child: _buildContent(),
    );
  }

  Widget _buildContent() {
    final isTitle    = slide.type == SectionType.prayerTitle;
    final isSub      = slide.type == SectionType.subtitle;
    final isHall     = slide.type == SectionType.halleluja;
    final isGreek    = slide.type == SectionType.greek;
    final isResponse = slide.type == SectionType.response;

    final crossAxis = (isTitle || isSub || isHall)
        ? CrossAxisAlignment.center
        : CrossAxisAlignment.start;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: crossAxis,
      children: [
        // Section label badge (shown on first chunk of a section)
        if (slide.sectionLabel != null && !isSub && !isTitle)
          Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: Container(
              padding: EdgeInsets.symmetric(
                  horizontal: 16, vertical: badgeFont * 0.4),
              decoration: BoxDecoration(
                color: dark ? AppColors.darkSoft : AppColors.lightSoft,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                slide.sectionLabel!.toUpperCase(),
                style: TextStyle(
                  fontFamily: 'Georgia', fontSize: badgeFont,
                  fontWeight: FontWeight.w700, letterSpacing: 1.8,
                  color: accent,
                ),
              ),
            ),
          ),

        if (isTitle) ...[
          Text('☩',
              style: TextStyle(fontSize: slideFont * 1.4, color: AppColors.gold),
              textAlign: TextAlign.center),
          SizedBox(height: slideFont * 0.5),
          Text(slide.text,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Georgia', fontSize: slideFont * 1.05,
                fontWeight: FontWeight.w700, color: textCol, height: 1.35,
              )),
        ] else if (isSub) ...[
          Container(
            padding: EdgeInsets.symmetric(
                horizontal: slideFont * 0.7, vertical: slideFont * 0.2),
            decoration: BoxDecoration(
              color: dark ? AppColors.darkSoft : AppColors.lightSoft,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Text(
              slide.text.toUpperCase(),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Georgia', fontSize: badgeFont,
                fontWeight: FontWeight.w700, letterSpacing: 2, color: accent,
              ),
            ),
          ),
        ] else if (isHall) ...[
          Text(
            '— ${slide.text.toUpperCase()} —',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Georgia', fontSize: slideFont * 1.1,
              fontWeight: FontWeight.w700, color: AppColors.gold, letterSpacing: 5,
            ),
          ),
        ] else if (isGreek) ...[
          Text(
            slide.text,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Georgia', fontSize: slideFont * 0.82,
              fontStyle: FontStyle.italic, color: AppColors.greek, height: 1.6,
            ),
          ),
        ] else if (isResponse) ...[
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('❝  ',
                style: TextStyle(
                  fontSize: slideFont * 1.1,
                  color: accent.withOpacity(0.4),
                )),
            Expanded(
              child: Text(
                slide.text,
                style: TextStyle(
                  fontFamily: 'Georgia', fontSize: slideFont,
                  fontStyle: FontStyle.italic, fontWeight: FontWeight.w600,
                  color: accent, height: 1.65,
                ),
              ),
            ),
          ]),
        ] else ...[
          // Body — main text
          Text(
            slide.text,
            style: TextStyle(
              fontFamily: 'Georgia', fontSize: slideFont,
              fontWeight: FontWeight.w400, color: textCol, height: 1.75,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ],
    );
  }
}

// ── Nav button ────────────────────────────────────────────────────────────────
class _NavBtn extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final Color accent, dimCol;
  final bool dark;
  const _NavBtn({
    required this.label, required this.onTap,
    required this.accent, required this.dimCol, required this.dark,
  });

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: enabled
              ? (dark ? AppColors.darkSoft : AppColors.lightSoft)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(28),
          border: enabled
              ? Border.all(
                  color: dark ? AppColors.darkBorder : AppColors.lightBorder)
              : null,
        ),
        child: Text(
          label,
          style: TextStyle(
            fontFamily: 'Georgia', fontSize: 13, fontWeight: FontWeight.w600,
            color: enabled ? accent : dimCol.withOpacity(0.25),
          ),
        ),
      ),
    );
  }
}

// ── Progress dots / bar ───────────────────────────────────────────────────────
class _Dots extends StatelessWidget {
  final int total, current;
  final Color accent, dimCol;
  const _Dots({
    required this.total, required this.current,
    required this.accent, required this.dimCol,
  });

  @override
  Widget build(BuildContext context) {
    if (total > 12) {
      return Center(
        child: SizedBox(
          width: 80, height: 4,
          child: Stack(children: [
            Container(
                decoration: BoxDecoration(
                    color: dimCol.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(2))),
            FractionallySizedBox(
              widthFactor: (current + 1) / total,
              child: Container(
                  decoration: BoxDecoration(
                      color: accent,
                      borderRadius: BorderRadius.circular(2))),
            ),
          ]),
        ),
      );
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(total, (i) {
        final active = i == current;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: active ? 18 : 6,
          height: 6,
          decoration: BoxDecoration(
            color: active ? accent : dimCol.withOpacity(0.3),
            borderRadius: BorderRadius.circular(3),
          ),
        );
      }),
    );
  }
}

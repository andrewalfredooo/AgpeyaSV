// lib/screens/prayer_screen.dart
//
// FEATURES:
//  1. SWIPE-LEFT GESTURE → Section Navigation Drawer
//     - GestureDetector wraps the body; a left swipe (dx < -60) opens the drawer
//     - The drawer slides in from the right edge with an AnimationController
//     - Each row in the drawer shows the section title; tapping it scrolls the
//       main list to the exact pixel offset of that section (computed after layout
//       using GlobalKeys attached to each SectionBlock heading)
//     - A swipe-right on the drawer, or tapping the scrim, closes it
//
//  2. PORTRAIT & LANDSCAPE layouts preserved from v2
//
//  3. Font size FAB in portrait; inline controls in landscape index panel

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/prayer_data.dart';
import '../providers/app_settings_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/section_block.dart';
import 'slideshow_screen.dart';

// ── Section index entry ───────────────────────────────────────────────────────
class _SectionEntry {
  final String title;
  final GlobalKey key;    // attached to the heading widget in the scroll list
  _SectionEntry({required this.title}) : key = GlobalKey();
}

// ─────────────────────────────────────────────────────────────────────────────
class PrayerScreen extends StatefulWidget {
  final Prayer prayer;
  const PrayerScreen({super.key, required this.prayer});

  @override
  State<PrayerScreen> createState() => _PrayerScreenState();
}

class _PrayerScreenState extends State<PrayerScreen>
    with SingleTickerProviderStateMixin {
  final ScrollController _scroll = ScrollController();

  // Built once in initState; contains one entry per subtitle/prayerTitle
  final List<_SectionEntry> _sections = [];

  // Maps section index → its position in the sections list of the prayer
  final List<int> _sectionSectionIdx = [];

  // ── Drawer animation ───────────────────────────────────────────────────────
  late final AnimationController _drawerCtrl;
  late final Animation<Offset>   _drawerSlide;
  bool _drawerOpen = false;

  // Swipe gesture tracking
  double _swipeStartX = 0;

  @override
  void initState() {
    super.initState();
    _buildSectionIndex();

    _drawerCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 280),
    );
    _drawerSlide = Tween<Offset>(
      begin: const Offset(1.0, 0.0), // starts off-screen right
      end:   Offset.zero,
    ).animate(CurvedAnimation(parent: _drawerCtrl, curve: Curves.easeOutCubic));
  }

  void _buildSectionIndex() {
    for (int i = 0; i < widget.prayer.sections.length; i++) {
      final s = widget.prayer.sections[i];
      if (s.type == SectionType.subtitle || s.type == SectionType.prayerTitle) {
        _sections.add(_SectionEntry(title: s.text.replaceAll('\n', ' ')));
        _sectionSectionIdx.add(i);
      }
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    _drawerCtrl.dispose();
    super.dispose();
  }

  // ── Drawer open / close ───────────────────────────────────────────────────
  void _openDrawer() {
    setState(() => _drawerOpen = true);
    _drawerCtrl.forward();
  }

  void _closeDrawer() {
    _drawerCtrl.reverse().then((_) {
      if (mounted) setState(() => _drawerOpen = false);
    });
  }

  // ── Jump to section by scrolling to its GlobalKey's render position ───────
  void _jumpTo(int sectionIndex) {
    _closeDrawer();
    // Small delay so drawer close animation doesn't fight the scroll
    Future.delayed(const Duration(milliseconds: 60), () {
      final ctx = _sections[sectionIndex].key.currentContext;
      if (ctx != null) {
        Scrollable.ensureVisible(
          ctx,
          duration: const Duration(milliseconds: 420),
          curve: Curves.easeInOut,
          alignment: 0.0,   // align to top of viewport
          alignmentPolicy: ScrollPositionAlignmentPolicy.explicit,
        );
      }
    });
  }

  // Fallback fractional jump used in landscape panel (keys not always built)
  void _jumpFractional(int index) {
    final total = widget.prayer.sections.length;
    final pos   = _sectionSectionIdx[index];
    final frac  = pos / total;
    final max   = _scroll.position.maxScrollExtent;
    _scroll.animateTo(
      max * frac,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  // ── Swipe gesture handlers ────────────────────────────────────────────────
  void _onHorizontalDragStart(DragStartDetails d) {
    _swipeStartX = d.globalPosition.dx;
  }

  void _onHorizontalDragEnd(DragEndDetails d) {
    final dx = d.globalPosition.dx - _swipeStartX;
    if (dx < -60 && !_drawerOpen) _openDrawer();
    if (dx >  60 &&  _drawerOpen) _closeDrawer();
  }

  @override
  Widget build(BuildContext context) {
    final settings    = context.watch<AppSettingsProvider>();
    final dark        = settings.darkMode;
    final fontSize    = settings.fontSize;
    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    return Scaffold(
      backgroundColor: dark ? AppColors.darkBg : AppColors.lightBg,
      appBar: _buildAppBar(dark),
      body: Stack(
        children: [
          // ── Main content with swipe detector ─────────────────────────────
          GestureDetector(
            onHorizontalDragStart: _onHorizontalDragStart,
            onHorizontalDragEnd:   _onHorizontalDragEnd,
            behavior: HitTestBehavior.translucent,
            child: isLandscape
                ? _LandscapeBody(
                    prayer:   widget.prayer,
                    scroll:   _scroll,
                    sections: _sections,
                    fontSize: fontSize,
                    dark:     dark,
                    onJump:   _jumpFractional,
                  )
                : _PortraitBody(
                    prayer:   widget.prayer,
                    scroll:   _scroll,
                    sections: _sections,
                    fontSize: fontSize,
                    dark:     dark,
                  ),
          ),

          // ── Scrim (tapping closes drawer) ─────────────────────────────────
          if (_drawerOpen)
            GestureDetector(
              onTap: _closeDrawer,
              child: AnimatedOpacity(
                opacity: _drawerOpen ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 200),
                child: Container(color: Colors.black.withOpacity(0.45)),
              ),
            ),

          // ── Sliding section drawer ────────────────────────────────────────
          if (_drawerOpen)
            Positioned.fill(
              child: Align(
                alignment: Alignment.centerRight,
                child: SlideTransition(
                  position: _drawerSlide,
                  child: _SectionDrawer(
                    sections:  _sections,
                    dark:      dark,
                    onSelect:  _jumpTo,
                    onClose:   _closeDrawer,
                  ),
                ),
              ),
            ),
        ],
      ),
      floatingActionButton: (_drawerOpen || isLandscape)
          ? null
          : _FontSizeFab(dark: dark),
    );
  }

  PreferredSizeWidget _buildAppBar(bool dark) {
    return AppBar(
      backgroundColor: dark ? AppColors.darkBg : AppColors.lightBg,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_rounded),
        onPressed: () => Navigator.pop(context),
      ),
      title: Column(children: [
        Text(
          widget.prayer.title,
          style: TextStyle(
            fontFamily: 'Georgia', fontSize: 15, fontWeight: FontWeight.w700,
            letterSpacing: 0.3,
            color: dark ? AppColors.darkText : AppColors.lightText,
          ),
        ),
        Text(
          widget.prayer.subtitle,
          style: TextStyle(
            fontFamily: 'Georgia', fontSize: 10, fontStyle: FontStyle.italic,
            color: dark ? AppColors.darkDim : AppColors.lightDim,
          ),
        ),
      ]),
      actions: [
        // Section drawer hint icon
        IconButton(
          icon: Icon(Icons.format_list_bulleted_rounded,
              color: dark ? AppColors.darkDim : AppColors.lightDim, size: 20),
          tooltip: 'Avsnitt (svep vänster)',
          onPressed: _openDrawer,
        ),
        TextButton.icon(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => SlideshowScreen(prayer: widget.prayer),
              fullscreenDialog: true,
            ),
          ),
          icon: Icon(Icons.present_to_all_rounded, size: 17,
              color: dark ? AppColors.darkAccent : AppColors.lightAccent),
          label: Text('Bildspel',
              style: TextStyle(
                fontFamily: 'Georgia', fontSize: 12, fontWeight: FontWeight.w600,
                color: dark ? AppColors.darkAccent : AppColors.lightAccent,
              )),
        ),
        const SizedBox(width: 4),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1),
        child: Divider(height: 1, thickness: 1,
            color: dark ? AppColors.darkBorder : AppColors.lightBorder),
      ),
    );
  }
}

// ── Section navigation drawer (slides in from right) ─────────────────────────
class _SectionDrawer extends StatelessWidget {
  final List<_SectionEntry> sections;
  final bool dark;
  final void Function(int) onSelect;
  final VoidCallback onClose;

  const _SectionDrawer({
    required this.sections,
    required this.dark,
    required this.onSelect,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final bg     = dark ? AppColors.darkSurface : AppColors.lightSurface;
    final border = dark ? AppColors.darkBorder   : AppColors.lightBorder;
    final accent = dark ? AppColors.darkAccent   : AppColors.lightAccent;
    final text   = dark ? AppColors.darkText     : AppColors.lightText;
    final dim    = dark ? AppColors.darkDim      : AppColors.lightDim;
    final screenW = MediaQuery.of(context).size.width;

    return Container(
      width: screenW * 0.78,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20),
          bottomLeft: Radius.circular(20),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.35),
            blurRadius: 24,
            offset: const Offset(-6, 0),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 16, 12),
            child: Row(children: [
              const Text('☩', style: TextStyle(fontSize: 20, color: AppColors.gold)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Bönenavigation',
                  style: TextStyle(
                    fontFamily: 'Georgia', fontSize: 16, fontWeight: FontWeight.w700,
                    color: text,
                  ),
                ),
              ),
              IconButton(
                icon: Icon(Icons.close_rounded, color: dim, size: 20),
                onPressed: onClose,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ]),
          ),
          Divider(height: 1, thickness: 1, color: border),

          // Hint
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 10, 20, 4),
            child: Text(
              'Tryck på ett avsnitt för att hoppa dit',
              style: TextStyle(
                fontFamily: 'Georgia', fontSize: 11, fontStyle: FontStyle.italic,
                color: dim,
              ),
            ),
          ),

          // Section list
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: sections.length,
              separatorBuilder: (_, __) =>
                  Divider(height: 1, indent: 20, endIndent: 20, color: border),
              itemBuilder: (_, i) {
                final isTitle = sections[i].title.contains('\n') ||
                    sections[i].title == sections[i].title.toUpperCase();
                return InkWell(
                  onTap: () => onSelect(i),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 12),
                    child: Row(children: [
                      Container(
                        width: 3,
                        height: 28,
                        decoration: BoxDecoration(
                          color: i == 0
                              ? accent
                              : border,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          sections[i].title,
                          style: TextStyle(
                            fontFamily: 'Georgia',
                            fontSize: isTitle ? 13 : 14,
                            fontWeight: isTitle
                                ? FontWeight.w400
                                : FontWeight.w600,
                            color: isTitle ? dim : text,
                            height: 1.35,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Icon(Icons.arrow_forward_ios_rounded,
                          size: 11, color: border),
                    ]),
                  ),
                );
              },
            ),
          ),
        ]),
      ),
    );
  }
}

// ── Portrait body — sections tagged with GlobalKeys ───────────────────────────
class _PortraitBody extends StatelessWidget {
  final Prayer prayer;
  final ScrollController scroll;
  final List<_SectionEntry> sections;
  final double fontSize;
  final bool dark;

  const _PortraitBody({
    required this.prayer,
    required this.scroll,
    required this.sections,
    required this.fontSize,
    required this.dark,
  });

  @override
  Widget build(BuildContext context) {
    int sectionCounter = 0;

    return Scrollbar(
      controller: scroll,
      child: SingleChildScrollView(
        controller: scroll,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Each section block that is a heading gets a GlobalKey container
            // so Scrollable.ensureVisible can jump to it precisely.
            ...prayer.sections.map((s) {
              if (s.type == SectionType.subtitle ||
                  s.type == SectionType.prayerTitle) {
                final idx = sectionCounter < sections.length
                    ? sectionCounter
                    : 0;
                final entry = sections[idx];
                sectionCounter++;
                return KeyedSubtree(
                  key: entry.key,
                  child: SectionBlock(
                      section: s, fontSize: fontSize, dark: dark),
                );
              }
              return SectionBlock(
                  section: s, fontSize: fontSize, dark: dark);
            }),
            const SizedBox(height: 80),
            _EndMark(dark: dark),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }
}

// ── Landscape body ────────────────────────────────────────────────────────────
class _LandscapeBody extends StatelessWidget {
  final Prayer prayer;
  final ScrollController scroll;
  final List<_SectionEntry> sections;
  final double fontSize;
  final bool dark;
  final void Function(int) onJump;

  const _LandscapeBody({
    required this.prayer,
    required this.scroll,
    required this.sections,
    required this.fontSize,
    required this.dark,
    required this.onJump,
  });

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<AppSettingsProvider>();
    return Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      // Left index panel
      Container(
        width: 170,
        decoration: BoxDecoration(
          color: dark ? AppColors.darkSurface : AppColors.lightSurface,
          border: Border(
            right: BorderSide(
                color: dark ? AppColors.darkBorder : AppColors.lightBorder),
          ),
        ),
        child: Column(children: [
          // Font size controls
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                    color: dark ? AppColors.darkBorder : AppColors.lightBorder),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _SmallBtn(
                  icon: Icons.remove,
                  onTap: settings.decreaseFontSize,
                  enabled: settings.fontSize > AppSettingsProvider.minFontSize,
                  dark: dark,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text('${settings.fontSize.round()} pt',
                      style: TextStyle(
                        fontFamily: 'Georgia', fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: dark ? AppColors.darkText : AppColors.lightText,
                      )),
                ),
                _SmallBtn(
                  icon: Icons.add,
                  onTap: settings.increaseFontSize,
                  enabled: settings.fontSize < AppSettingsProvider.maxFontSize,
                  dark: dark,
                ),
              ],
            ),
          ),
          // Section list
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 6),
              itemCount: sections.length,
              itemBuilder: (_, i) => InkWell(
                onTap: () => onJump(i),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  child: Text(
                    sections[i].title,
                    style: TextStyle(
                      fontFamily: 'Georgia', fontSize: 11,
                      color: dark ? AppColors.darkDim : AppColors.lightDim,
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ),
          ),
        ]),
      ),
      // Reading area
      Expanded(
        child: Scrollbar(
          controller: scroll,
          child: SingleChildScrollView(
            controller: scroll,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(28, 20, 28, 40),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 680),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ...prayer.sections.map((s) =>
                        SectionBlock(section: s, fontSize: fontSize, dark: dark)),
                    const SizedBox(height: 40),
                    _EndMark(dark: dark),
                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ]);
  }
}

// ── End marker ────────────────────────────────────────────────────────────────
class _EndMark extends StatelessWidget {
  final bool dark;
  const _EndMark({required this.dark});
  @override
  Widget build(BuildContext context) => Center(
        child: Column(children: [
          const Text('✦  ✦  ✦',
              style: TextStyle(
                  color: AppColors.gold, fontSize: 16, letterSpacing: 6)),
          const SizedBox(height: 8),
          Text('Slut på bönen',
              style: TextStyle(
                fontFamily: 'Georgia', fontSize: 11,
                fontStyle: FontStyle.italic, letterSpacing: 1.5,
                color: dark ? AppColors.darkDim : AppColors.lightDim,
              )),
        ]),
      );
}

// ── Portrait FAB ──────────────────────────────────────────────────────────────
class _FontSizeFab extends StatelessWidget {
  final bool dark;
  const _FontSizeFab({required this.dark});
  @override
  Widget build(BuildContext context) {
    final settings = context.watch<AppSettingsProvider>();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      decoration: BoxDecoration(
        color: dark ? AppColors.darkSurface : AppColors.lightSurface,
        borderRadius: BorderRadius.circular(40),
        border:
            Border.all(color: dark ? AppColors.darkBorder : AppColors.lightBorder),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(dark ? 0.3 : 0.1),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        _FabBtn(
          icon: Icons.remove,
          onTap: settings.decreaseFontSize,
          enabled: settings.fontSize > AppSettingsProvider.minFontSize,
          dark: dark,
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Text('${settings.fontSize.round()}',
              style: TextStyle(
                fontFamily: 'Georgia', fontSize: 13, fontWeight: FontWeight.w700,
                color: dark ? AppColors.darkText : AppColors.lightText,
              )),
        ),
        _FabBtn(
          icon: Icons.add,
          onTap: settings.increaseFontSize,
          enabled: settings.fontSize < AppSettingsProvider.maxFontSize,
          dark: dark,
        ),
      ]),
    );
  }
}

class _FabBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool enabled, dark;
  const _FabBtn(
      {required this.icon, required this.onTap,
       required this.enabled, required this.dark});
  @override
  Widget build(BuildContext context) {
    final color = enabled
        ? (dark ? AppColors.darkAccent : AppColors.lightAccent)
        : (dark ? AppColors.darkBorder : AppColors.lightBorder);
    return InkWell(
      borderRadius: BorderRadius.circular(30),
      onTap: enabled ? onTap : null,
      child: Padding(
          padding: const EdgeInsets.all(8),
          child: Icon(icon, size: 17, color: color)),
    );
  }
}

class _SmallBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool enabled, dark;
  const _SmallBtn(
      {required this.icon, required this.onTap,
       required this.enabled, required this.dark});
  @override
  Widget build(BuildContext context) {
    final color = enabled
        ? (dark ? AppColors.darkAccent : AppColors.lightAccent)
        : (dark ? AppColors.darkBorder : AppColors.lightBorder);
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: enabled ? onTap : null,
      child: Padding(
          padding: const EdgeInsets.all(5),
          child: Icon(icon, size: 15, color: color)),
    );
  }
}

// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_islamic_icons/catalog.dart';

enum _ViewMode { paired, regular, solid }

class AllIconsPage extends StatefulWidget {
  const AllIconsPage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
  });

  final bool isDarkMode;
  final VoidCallback onToggleTheme;

  @override
  State<AllIconsPage> createState() => _AllIconsPageState();
}

class _AllIconsPageState extends State<AllIconsPage> {
  final TextEditingController _searchController = TextEditingController();
  int _tabIndex = 0;
  String _query = '';
  IslamicIconCategory? _selectedCategory;
  _ViewMode _viewMode = _ViewMode.paired;
  double _iconSize = 32;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<IslamicIconEntry> get _filteredEntries =>
      IslamicIconsCatalog.search(_query, category: _selectedCategory);

  void _copySnippet(BuildContext context, String getterName) {
    final snippet = 'const Icon(FlutterIslamicIcons.$getterName)';
    Clipboard.setData(ClipboardData(text: snippet));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Copied: $snippet'),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
  }

  void _showIconInspector(IslamicIconEntry entry) {
    final theme = Theme.of(context);
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  entry.label,
                  style: theme.textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  '${entry.category.displayName} • ${entry.description}',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: _VariantPreviewCard(
                        title: 'Regular',
                        getterName: entry.regularName,
                        icon: entry.regular,
                        onCopy: () {
                          Navigator.pop(ctx);
                          _copySnippet(context, entry.regularName);
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _VariantPreviewCard(
                        title: 'Solid',
                        getterName: entry.solidName,
                        icon: entry.solid,
                        onCopy: () {
                          Navigator.pop(ctx);
                          _copySnippet(context, entry.solidName);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: entry.keywords
                      .map(
                        (k) => Chip(
                          label: Text(k, style: theme.textTheme.labelSmall),
                          visualDensity: VisualDensity.compact,
                        ),
                      )
                      .toList(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildGalleryTab(
      BuildContext context, List<IslamicIconEntry> entries) {
    final theme = Theme.of(context);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
          child: SearchBar(
            controller: _searchController,
            hintText:
                'Search ${FlutterIslamicIcons.iconCount} icons (e.g. kaaba, fajr, halal, quran)...',
            leading: const Icon(Icons.search),
            trailing: [
              if (_query.isNotEmpty)
                IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _query = '');
                  },
                ),
            ],
            onChanged: (value) => setState(() => _query = value),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(
            children: [
              Expanded(
                child: SegmentedButton<_ViewMode>(
                  segments: const [
                    ButtonSegment(
                      value: _ViewMode.paired,
                      label: Text('Paired'),
                    ),
                    ButtonSegment(
                      value: _ViewMode.regular,
                      label: Text('Regular'),
                    ),
                    ButtonSegment(
                      value: _ViewMode.solid,
                      label: Text('Solid'),
                    ),
                  ],
                  selected: {_viewMode},
                  onSelectionChanged: (selection) =>
                      setState(() => _viewMode = selection.first),
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                width: 110,
                child: Slider(
                  min: 20,
                  max: 52,
                  divisions: 8,
                  value: _iconSize,
                  label: '${_iconSize.round()}px',
                  onChanged: (v) => setState(() => _iconSize = v),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 46,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FilterChip(
                  label: Text('All (${IslamicIconsCatalog.entries.length})'),
                  selected: _selectedCategory == null,
                  onSelected: (_) => setState(() => _selectedCategory = null),
                ),
              ),
              for (final category in IslamicIconCategory.values)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(category.displayName),
                    selected: _selectedCategory == category,
                    onSelected: (selected) => setState(
                      () => _selectedCategory = selected ? category : null,
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Expanded(
          child: entries.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        FlutterIslamicIcons.crescentStars,
                        size: 56,
                        color: theme.colorScheme.outline,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'No icons found for "$_query"',
                        style: theme.textTheme.titleMedium,
                      ),
                    ],
                  ),
                )
              : LayoutBuilder(
                  builder: (context, constraints) {
                    final minTileWidth =
                        _viewMode == _ViewMode.paired ? 156.0 : 108.0;
                    final crossAxisCount = (constraints.maxWidth / minTileWidth)
                        .floor()
                        .clamp(2, 8);
                    return GridView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio:
                            _viewMode == _ViewMode.paired ? 1.35 : 0.96,
                      ),
                      itemCount: entries.length,
                      itemBuilder: (context, index) {
                        final entry = entries[index];
                        return _IconGridTile(
                          entry: entry,
                          mode: _viewMode,
                          iconSize: _iconSize,
                          onTap: () => _showIconInspector(entry),
                        );
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildShowcaseTab(BuildContext context) {
    final theme = Theme.of(context);
    const prayerTimes = [
      ('Fajr', '05:12', FlutterIslamicIcons.fajr, false),
      ('Dhuhr', '13:04', FlutterIslamicIcons.solidDhuhr, true),
      ('Asr', '16:28', FlutterIslamicIcons.asr, false),
      ('Maghrib', '19:15', FlutterIslamicIcons.maghrib, false),
      ('Isha', '20:42', FlutterIslamicIcons.isha, false),
    ];

    const quickTools = [
      ('Quran', FlutterIslamicIcons.solidQuranRehal),
      ('Qibla', FlutterIslamicIcons.solidQiblaCompass),
      ('Zikirmatik', FlutterIslamicIcons.solidZikirmatik),
      ('Adhkar', FlutterIslamicIcons.solidAdhkarMorning),
      ('Halal', FlutterIslamicIcons.solidHalal),
      ('Zakat', FlutterIslamicIcons.solidZakatCalculator),
      ('Hajj', FlutterIslamicIcons.solidTawaf),
      ('Madinah', FlutterIslamicIcons.solidMasjidNabawi),
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Text(
          'Prayer Times Card',
          style: theme.textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Card(
          elevation: 0,
          color: theme.colorScheme.primaryContainer.withValues(alpha: 0.45),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                for (final (name, time, icon, active) in prayerTimes)
                  Column(
                    children: [
                      IslamicIcon(
                        icon,
                        size: 28,
                        color: active
                            ? theme.colorScheme.primary
                            : theme.colorScheme.onSurfaceVariant,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        name,
                        style: theme.textTheme.labelMedium?.copyWith(
                          fontWeight:
                              active ? FontWeight.bold : FontWeight.normal,
                        ),
                      ),
                      Text(
                        time,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: theme.colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Islamic App Quick Actions',
          style: theme.textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 4,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: [
            for (final (label, icon) in quickTools)
              Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: BorderSide(color: theme.colorScheme.outlineVariant),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IslamicIcon(
                      icon,
                      size: 30,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      label,
                      style: theme.textTheme.labelSmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          'Quran Reader Toolbar',
          style: theme.textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Card(
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(color: theme.colorScheme.outlineVariant),
          ),
          child: const Padding(
            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                IslamicIcon(FlutterIslamicIcons.quranSearch, size: 24),
                IslamicIcon(FlutterIslamicIcons.ayahTranslation, size: 24),
                IslamicIcon(FlutterIslamicIcons.tafsir, size: 24),
                IslamicIcon(FlutterIslamicIcons.diacritics, size: 24),
                IslamicIcon(FlutterIslamicIcons.arabicFontSize, size: 24),
                IslamicIcon(FlutterIslamicIcons.ayahRepeat, size: 24),
                IslamicIcon(FlutterIslamicIcons.quranBookmark, size: 24),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final entries = _filteredEntries;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            IslamicIcon(
              FlutterIslamicIcons.solidMasjidNabawi,
              color: theme.colorScheme.primary,
            ),
            const SizedBox(width: 10),
            const Text('Flutter Islamic Icons'),
          ],
        ),
        actions: [
          if (_tabIndex == 0)
            Center(
              child: Padding(
                padding: const EdgeInsets.only(right: 4),
                child: Badge(
                  label: Text('${entries.length * 2}'),
                  backgroundColor: theme.colorScheme.primaryContainer,
                  textColor: theme.colorScheme.onPrimaryContainer,
                ),
              ),
            ),
          IconButton(
            tooltip: 'Toggle theme',
            onPressed: widget.onToggleTheme,
            icon: IslamicIcon.toggle(
              regular: FlutterIslamicIcons.solidIsha,
              solid: FlutterIslamicIcons.dhuhr,
              isSolid: widget.isDarkMode,
            ),
          ),
        ],
      ),
      body: _tabIndex == 0
          ? _buildGalleryTab(context, entries)
          : _buildShowcaseTab(context),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: (idx) => setState(() => _tabIndex = idx),
        destinations: [
          NavigationDestination(
            icon: IslamicIcon.toggle(
              regular: FlutterIslamicIcons.islamicPattern,
              solid: FlutterIslamicIcons.solidIslamicPattern,
              isSolid: _tabIndex == 0,
            ),
            label: 'All Icons (${FlutterIslamicIcons.iconCount})',
          ),
          NavigationDestination(
            icon: IslamicIcon.toggle(
              regular: FlutterIslamicIcons.mosque,
              solid: FlutterIslamicIcons.solidMosque,
              isSolid: _tabIndex == 1,
            ),
            label: 'UI Showcase',
          ),
        ],
      ),
    );
  }
}

class _IconGridTile extends StatelessWidget {
  const _IconGridTile({
    required this.entry,
    required this.mode,
    required this.iconSize,
    required this.onTap,
  });

  final IslamicIconEntry entry;
  final _ViewMode mode;
  final double iconSize;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final iconColor = theme.colorScheme.primary;

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: theme.colorScheme.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Center(
                  child: switch (mode) {
                    _ViewMode.paired => Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Icon(
                            entry.regular,
                            size: iconSize,
                            color: iconColor,
                          ),
                          Icon(
                            entry.solid,
                            size: iconSize,
                            color: iconColor,
                          ),
                        ],
                      ),
                    _ViewMode.regular => Icon(
                        entry.regular,
                        size: iconSize,
                        color: iconColor,
                      ),
                    _ViewMode.solid => Icon(
                        entry.solid,
                        size: iconSize,
                        color: iconColor,
                      ),
                  },
                ),
              ),
              const SizedBox(height: 6),
              Text(
                mode == _ViewMode.solid ? entry.solidName : entry.regularName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _VariantPreviewCard extends StatelessWidget {
  const _VariantPreviewCard({
    required this.title,
    required this.getterName,
    required this.icon,
    required this.onCopy,
  });

  final String title;
  final String getterName;
  final IconData icon;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hexCode = '0x${icon.codePoint.toRadixString(16).padLeft(4, '0')}';

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color:
            theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          Text(title, style: theme.textTheme.labelMedium),
          const SizedBox(height: 10),
          Icon(icon, size: 48, color: theme.colorScheme.primary),
          const SizedBox(height: 8),
          Text(
            getterName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelMedium
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
          Text(
            hexCode,
            style: theme.textTheme.labelSmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          FilledButton.tonalIcon(
            onPressed: onCopy,
            icon: const Icon(Icons.copy, size: 16),
            label: const Text('Copy'),
          ),
        ],
      ),
    );
  }
}

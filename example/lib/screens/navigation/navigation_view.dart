import 'package:example/main.dart';
import 'package:example/widgets/code_snippet_card.dart';
import 'package:fluent_ui/fluent_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:window_manager/window_manager.dart';

import '../../widgets/page.dart';

class NavigationViewPage extends StatefulWidget {
  const NavigationViewPage({super.key});

  @override
  State<NavigationViewPage> createState() => _NavigationViewPageState();
}

class _NavigationViewPageState extends State<NavigationViewPage>
    with PageMixin {
  static const double itemHeight = 600;

  // Section 1: Display mode presets state
  int topIndex = 0;
  NavigationPaneDisplayMode displayMode = NavigationPaneDisplayMode.expanded;
  String pageTransition = 'Default';
  static const List<String> pageTransitions = [
    'Default',
    'Entrance',
    'Drill in',
    'Horizontal',
  ];

  String indicator = 'Sticky';
  static final Map<String, Widget> indicators = {
    'Sticky': const StickyNavigationIndicator(),
    'End': const EndNavigationIndicator(),
  };
  bool hasTopBar = true;
  List<NavigationPaneItem> items = [];

  // Section 2: Custom NavigationPaneDisplayMode state
  int customSelectedIndex = 0;
  PanePosition customPosition = PanePosition.left;
  PaneItemAlignment customItemAlignment = PaneItemAlignment.horizontal;
  bool customIsMinimal = false;
  bool customIsLargeIcon = false;
  bool customShowPaneItemLabel = true;
  bool customShowHeader = true;
  bool customShowFooter = true;
  bool customOverflowAtEnd = false;

  // Section 3: Per-item overflowBehavior & visibleWhen state
  int overflowDemoIndex = 0;
  NavigationPaneDisplayMode overflowDemoMode = NavigationPaneDisplayMode.bottom;
  bool showWidgetAdapterInAllModes = true;

  @override
  Widget build(final BuildContext context) {
    return ScaffoldPage.scrollable(
      header: const PageHeader(title: Text('NavigationView')),
      children: [
        const Text(
          'The NavigationView control provides top-level navigation for your app. '
          'It adapts to a variety of screen sizes and supports left, right, top, '
          'and bottom navigation styles.',
        ),
        const SizedBox(height: 16),

        // =====================================================================
        // Section 1: Presets
        // =====================================================================
        subtitle(content: const Text('Presets')),
        description(
          content: const Text(
            'Built-in NavigationPaneDisplayMode presets for desktop, tablet, '
            'mobile, and responsive layouts.',
          ),
        ),
        ...buildPresetsSection(),
        const SizedBox(height: 24),

        // =====================================================================
        // Section 2: Custom NavigationPaneDisplayMode
        // =====================================================================
        subtitle(content: const Text('Custom NavigationPaneDisplayMode')),
        description(
          content: const Text(
            'Combine PanePosition, PaneItemAlignment, icon sizing, and chrome '
            'visibility flags to build tailored navigation layouts.',
          ),
        ),
        ...buildCustomDisplayModeSection(),
        const SizedBox(height: 24),

        // =====================================================================
        // Section 3: Per-Item overflowBehavior & visibleWhen
        // =====================================================================
        subtitle(
          content: const Text('Per-Item overflowBehavior & visibleWhen'),
        ),
        description(
          content: const Text(
            'Control which items stay pinned or move to overflow in horizontal '
            'bars using PaneItemOverflowBehavior, and customize per-item '
            'visibility across display modes with visibleWhen.',
          ),
        ),
        ...buildPerItemBehaviorSection(),
      ],
    );
  }

  // ===========================================================================
  // Section 1: Presets Builder
  // ===========================================================================
  List<Widget> buildPresetsSection() {
    final presetDescriptions = <NavigationPaneDisplayMode, (String, String)>{
      NavigationPaneDisplayMode.auto: (
        'Auto display mode',
        'Legacy WinUI responsive preset: expanded on desktop, compact on tablet, '
            'and minimal on mobile.',
      ),
      NavigationPaneDisplayMode.adaptive: (
        'Adaptive display mode',
        'Cross-platform responsive preset: expanded on desktop, vertical rail on '
            'tablet, and bottom tab bar on mobile.',
      ),
      NavigationPaneDisplayMode.expanded: (
        'Expanded display mode',
        'The pane is expanded and positioned to the left of the content.',
      ),
      NavigationPaneDisplayMode.compact: (
        'Compact display mode',
        'The pane shows only icons until expanded and is positioned to the left '
            'of the content. When expanded, the pane overlays the content.',
      ),
      NavigationPaneDisplayMode.rail: (
        'Rail display mode',
        'A vertical compact rail with large icons and stacked labels below, '
            'ideal for tablet and productivity apps.',
      ),
      NavigationPaneDisplayMode.minimal: (
        'Minimal display mode',
        'Only the menu button is shown until the pane is opened. When opened, '
            'the pane overlays the left side of the content.',
      ),
      NavigationPaneDisplayMode.top: (
        'Top display mode',
        'The pane is positioned above the content.',
      ),
      NavigationPaneDisplayMode.bottom: (
        'Bottom display mode',
        'A mobile-friendly bottom tab bar with large icons and stacked labels below.',
      ),
    };

    final currentMeta =
        presetDescriptions[displayMode] ??
        ('Preset display mode', 'Configured NavigationPaneDisplayMode preset.');

    return [
      Wrap(
        runSpacing: 10,
        spacing: 10,
        children: [
          InfoLabel(
            label: 'Presets',
            child: ComboBox<NavigationPaneDisplayMode>(
              value: displayMode,
              items:
                  {
                    NavigationPaneDisplayMode.auto: 'Auto',
                    NavigationPaneDisplayMode.adaptive: 'Adaptive',
                    NavigationPaneDisplayMode.expanded: 'Expanded',
                    NavigationPaneDisplayMode.compact: 'Compact',
                    NavigationPaneDisplayMode.rail: 'Rail',
                    NavigationPaneDisplayMode.minimal: 'Minimal',
                    NavigationPaneDisplayMode.top: 'Top',
                    NavigationPaneDisplayMode.bottom: 'Bottom',
                  }.entries.map((final entry) {
                    return ComboBoxItem<NavigationPaneDisplayMode>(
                      value: entry.key,
                      child: Text(entry.value),
                    );
                  }).toList(),
              onChanged: (final mode) =>
                  setState(() => displayMode = mode ?? displayMode),
            ),
          ),
          InfoLabel(
            label: 'Page Transition',
            child: ComboBox<String>(
              items: pageTransitions
                  .map((final e) => ComboBoxItem(value: e, child: Text(e)))
                  .toList(),
              value: pageTransition,
              onChanged: (final transition) =>
                  setState(() => pageTransition = transition ?? pageTransition),
            ),
          ),
          InfoLabel(
            label: 'Indicator',
            child: ComboBox<String>(
              items: indicators.keys
                  .map((final e) => ComboBoxItem(value: e, child: Text(e)))
                  .toList(),
              value: indicator,
              onChanged: (final i) =>
                  setState(() => indicator = i ?? indicator),
            ),
          ),
          InfoLabel(
            label: '',
            child: Button(
              onPressed: () {
                Navigator.of(context, rootNavigator: true).push(
                  FluentPageRoute(
                    builder: (final context) {
                      return const NavigationViewShellRoute();
                    },
                  ),
                );
              },
              child: const Text('Open in a new screen'),
            ),
          ),
          InfoLabel(
            label: '',
            child: Checkbox(
              checked: hasTopBar,
              onChanged: (final value) {
                setState(() => hasTopBar = value ?? false);
              },
              content: const Text('Has top bar'),
            ),
          ),
        ],
      ),
      const SizedBox(height: 8),
      Text(
        '${currentMeta.$1}: ${currentMeta.$2}',
        style: FluentTheme.of(context).typography.caption,
      ),
      const SizedBox(height: 8),
      CodeSnippetCard(
        codeSnippet: '''NavigationView(
  titleBar: TitleBar(
    icon: const FlutterLogo(),
    title: const Text('Windows UI for Flutter'),
    subtitle: const Text('Preview'),
    content: Container(
      margin: const EdgeInsetsDirectional.symmetric(vertical: 6),
      constraints: const BoxConstraints(maxWidth: 380),
      child: Builder(builder: (context) {
        return AutoSuggestBox(items: []);
      }),
    ),
    endHeader: const FlutterLogo(),
    captionControls: const WindowButtons(),
  ),
  pane: NavigationPane(
    selected: topIndex,
    onChanged: (index) => setState(() => topIndex = index),
    displayMode: displayMode,
    indicator: indicators[indicator],
    header: const Text('Pane Header'),
    items: [
      PaneItem(
        icon: const WindowsIcon(WindowsIcons.home),
        selectedIcon: const WindowsIcon(WindowsIcons.home_solid),
        title: const Text('Home'),
body: const _NavigationBodyItem(),
),
PaneItemSeparator(),
PaneItem(
icon: const WindowsIcon(WindowsIcons.issue_tracking),
title: const Text('Track orders'),
infoBadge: const InfoBadge(source: Text('8')),
body: const _NavigationBodyItem(header: 'Badging', content: Text('...')),
),
PaneItem(
icon: const WindowsIcon(WindowsIcons.disable_updates),
title: const Text('Disabled Item'),
body: const _NavigationBodyItem(),
enabled: false,
),
PaneItemHeader(header: const Text('Apps')),
PaneItemExpander(
icon: const WindowsIcon(WindowsIcons.account_management),
title: const Text('Account'),
initiallyExpanded: true,
items: [
PaneItem(
icon: const WindowsIcon(WindowsIcons.mail),
title: const Text('Mail'),
body: const _NavigationBodyItem(),
),
PaneItem(
icon: const WindowsIcon(WindowsIcons.calendar),
title: const Text('Calendar'),
body: const _NavigationBodyItem(),
),
PaneItemHeader(header: const Text('Subscriptions')),
PaneItemExpander(
icon: const WindowsIcon(WindowsIcons.payment_card),
title: const Text('Cards'),
body: const _NavigationBodyItem(),
items: [
PaneItem(
icon: const WindowsIcon(WindowsIcons.payment_card),
title: const Text('Credit Card'),
body: const _NavigationBodyItem(),
),
PaneItem(
icon: const WindowsIcon(WindowsIcons.payment_card),
title: const Text('Debit Card'),
body: const _NavigationBodyItem(),
),
],
),
],
),
PaneItemWidgetAdapter(
child: Builder(builder: (context) {
final resolvedMode = NavigationView.dataOf(context).displayMode;
if (!resolvedMode.showPaneItemLabel! ||
resolvedMode.paneItemAlignment == PaneItemAlignment.vertical) {
return const FlutterLogo();
}
return ConstrainedBox(
constraints: const BoxConstraints(maxWidth: 200.0),
child: const Row(children: [
FlutterLogo(),
SizedBox(width: 6.0),
Flexible(child: Text('This is a custom widget')),
]),
);
}),
),
// Items added dynamically
...items,
],
footerItems: [
PaneItemSeparator(),
PaneItem(
icon: const WindowsIcon(WindowsIcons.settings),
title: const Text('Settings'),
body: const _NavigationBodyItem(),
),
PaneItemAction(
icon: const WindowsIcon(WindowsIcons.add),
title: const Text('Add New Item'),
onTap: () {
// Logic to add new items
},
),
],
),
)''',
        child: SizedBox(
          height: itemHeight,
          child: NavigationView(
            titleBar: hasTopBar
                ? TitleBar(
                    icon: const FlutterLogo(),
                    title: const Text('Windows UI for Flutter'),
                    subtitle: const Text('Preview'),
                    content: Container(
                      margin: const EdgeInsetsDirectional.symmetric(
                        vertical: 6,
                      ),
                      constraints: const BoxConstraints(maxWidth: 380),
                      child: Builder(
                        builder: (context) {
                          final allItems = NavigationView.dataOf(context)
                              .pane!
                              .allItems
                              .where(
                                (i) =>
                                    i is PaneItem &&
                                    i is! PaneItemExpander &&
                                    i.body != null &&
                                    i.enabled,
                              )
                              .cast();
                          return AutoSuggestBox(
                            items: [
                              for (final item in allItems)
                                AutoSuggestBoxItem(
                                  value: (item.title! as Text).data,
                                  label: (item.title! as Text).data!,
                                  onSelected: () {
                                    NavigationView.dataOf(
                                      context,
                                    ).pane?.changeTo(item);
                                  },
                                ),
                            ],
                          );
                        },
                      ),
                    ),
                    endHeader: const FlutterLogo(),
                    captionControls: const WindowButtons(),
                  )
                : null,
            onDisplayModeChanged: (final mode) {
              debugPrint('Changed to $mode');
            },
            pane: NavigationPane(
              selected: topIndex,
              onChanged: (final index) {
                debugPrint('Changed to $index');
                setState(() => topIndex = index);
              },
              displayMode: displayMode,
              indicator: indicators[indicator],
              header: const Text('Pane Header'),
              items: [
                PaneItem(
                  icon: const WindowsIcon(WindowsIcons.home),
                  selectedIcon: const WindowsIcon(WindowsIcons.home_solid),
                  title: const Text('Home'),
                  body: const _NavigationBodyItem(),
                  onTap: () => debugPrint('Tapped home'),
                ),
                PaneItemSeparator(),
                PaneItem(
                  icon: const WindowsIcon(WindowsIcons.mail),
                  title: const Text('Track orders'),
                  infoBadge: const InfoBadge(source: Text('8')),
                  body: const _NavigationBodyItem(
                    header: 'Badging',
                    content: Text(
                      'Badging is a non-intrusive and intuitive way to display '
                      'notifications or bring focus to an area within an app - '
                      'whether that be for notifications, indicating new content, '
                      'or showing an alert. An InfoBadge is a small piece of UI '
                      'that can be added into an app and customized to display a '
                      'number, icon, or a simple dot.',
                    ),
                  ),
                  onTap: () => debugPrint('Tapped track orders'),
                ),
                PaneItem(
                  icon: const WindowsIcon(WindowsIcons.people),
                  title: const Text('Teams layout'),
                  tooltip: 'Teams-style custom item content',
                  body: const _NavigationBodyItem(
                    header: 'Custom item content',
                    content: Text(
                      'The contentBuilder changes visual layout without replacing navigation behavior.',
                    ),
                  ),
                  contentBuilder: (context, data) => Padding(
                    padding: const EdgeInsetsDirectional.symmetric(vertical: 6),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [?data.icon, ?data.title],
                    ),
                  ),
                ),
                PaneItem(
                  icon: const WindowsIcon(WindowsIcons.disable_updates),
                  title: const Text('Disabled Item'),
                  body: const _NavigationBodyItem(),
                  enabled: false,
                  onTap: () => debugPrint('Tapped disabled'),
                ),
                PaneItemHeader(header: const Text('Apps')),
                PaneItemExpander(
                  icon: const WindowsIcon(WindowsIcons.switch_user),
                  title: const Text('Account'),
                  initiallyExpanded: true,
                  // ignore: avoid_redundant_argument_values
                  body: null,
                  onTap: () =>
                      debugPrint('Tapped account (expander without body)'),
                  items: [
                    PaneItem(
                      icon: const WindowsIcon(WindowsIcons.mail),
                      title: const Text('Mail'),
                      body: const _NavigationBodyItem(),
                      onTap: () => debugPrint('Tapped mail'),
                    ),
                    PaneItemHeader(header: const Text('Subscriptions')),
                    PaneItemExpander(
                      icon: const WindowsIcon(WindowsIcons.payment_card),
                      title: const Text('Cards'),
                      body: const _NavigationBodyItem(),
                      onTap: () => debugPrint('Tapped cards'),
                      items: [
                        PaneItem(
                          icon: const WindowsIcon(WindowsIcons.payment_card),
                          title: const Text('Credit Card'),
                          body: const _NavigationBodyItem(),
                          onTap: () => debugPrint('Tapped credit card'),
                        ),
                        PaneItem(
                          icon: const WindowsIcon(WindowsIcons.payment_card),
                          title: const Text('Debit Card'),
                          body: const _NavigationBodyItem(),
                          onTap: () => debugPrint('Tapped debit card'),
                        ),
                      ],
                    ),
                    PaneItem(
                      icon: const WindowsIcon(WindowsIcons.calendar),
                      title: const Text('Calendar'),
                      body: const _NavigationBodyItem(),
                      onTap: () => debugPrint('Tapped calendar'),
                    ),
                  ],
                ),
                PaneItemWidgetAdapter(
                  child: Builder(
                    builder: (final context) {
                      final resolvedMode = NavigationView.dataOf(
                        context,
                      ).displayMode;
                      if (!resolvedMode.showPaneItemLabel! ||
                          resolvedMode.paneItemAlignment ==
                              PaneItemAlignment.vertical) {
                        return const FlutterLogo();
                      }
                      return ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 200),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            FlutterLogo(),
                            SizedBox(width: 6),
                            Flexible(child: Text('This is a custom widget')),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                ...items,
              ],
              footerItems: [
                PaneItemSeparator(),
                PaneItem(
                  icon: const WindowsIcon(WindowsIcons.settings),
                  title: const Text('Settings'),
                  body: const _NavigationBodyItem(),
                ),
                PaneItemAction(
                  icon: const WindowsIcon(WindowsIcons.add),
                  title: const Text('Add New Item'),
                  onTap: () {
                    items.add(
                      PaneItem(
                        icon: const WindowsIcon(WindowsIcons.new_folder),
                        title: const Text('New Item'),
                        body: const Center(
                          child: Text('This is a newly added Item'),
                        ),
                      ),
                    );
                    setState(() {});
                  },
                ),
              ],
            ),
            transitionBuilder: pageTransition == 'Default'
                ? null
                : (final child, final animation) {
                    switch (pageTransition) {
                      case 'Entrance':
                        return EntrancePageTransition(
                          animation: animation,
                          child: child,
                        );
                      case 'Drill in':
                        return DrillInPageTransition(
                          animation: animation,
                          child: child,
                        );
                      case 'Horizontal':
                        return HorizontalSlidePageTransition(
                          animation: animation,
                          child: child,
                        );
                      default:
                        throw UnsupportedError(
                          '$pageTransition is not a supported transition',
                        );
                    }
                  },
          ),
        ),
      ),
    ];
  }

  // ===========================================================================
  // Section 2: Custom NavigationPaneDisplayMode Builder
  // ===========================================================================
  List buildCustomDisplayModeSection() {
    final customMode = NavigationPaneDisplayMode(
      position: customPosition,
      paneItemAlignment: customItemAlignment,
      isMinimal: customIsMinimal,
      isLargeIcon: customIsLargeIcon,
      showPaneItemLabel: customShowPaneItemLabel,
      showHeader: customShowHeader,
      showFooter: customShowFooter,
      overflowAtEnd: customOverflowAtEnd,
    );
    return [
      Wrap(
        runSpacing: 12,
        spacing: 12,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          InfoLabel(
            label: 'PanePosition',
            child: ComboBox(
              value: customPosition,
              items: PanePosition.values
                  .map((pos) => ComboBoxItem(value: pos, child: Text(pos.name)))
                  .toList(),
              onChanged: (pos) {
                if (pos != null) setState(() => customPosition = pos);
              },
            ),
          ),
          InfoLabel(
            label: 'PaneItemAlignment',
            child: ComboBox(
              value: customItemAlignment,
              items: PaneItemAlignment.values
                  .map(
                    (align) =>
                        ComboBoxItem(value: align, child: Text(align.name)),
                  )
                  .toList(),
              onChanged: (align) {
                if (align != null) setState(() => customItemAlignment = align);
              },
            ),
          ),
          Checkbox(
            checked: customIsMinimal,
            onChanged: (v) => setState(() => customIsMinimal = v ?? false),
            content: const Text('isMinimal'),
          ),
          Checkbox(
            checked: customIsLargeIcon,
            onChanged: (v) => setState(() => customIsLargeIcon = v ?? false),
            content: const Text('isLargeIcon'),
          ),
          Checkbox(
            checked: customShowPaneItemLabel,
            onChanged: (v) =>
                setState(() => customShowPaneItemLabel = v ?? true),
            content: const Text('showPaneItemLabel'),
          ),
          Checkbox(
            checked: customShowHeader,
            onChanged: (v) => setState(() => customShowHeader = v ?? true),
            content: const Text('showHeader'),
          ),
          Checkbox(
            checked: customShowFooter,
            onChanged: (v) => setState(() => customShowFooter = v ?? true),
            content: const Text('showFooter'),
          ),
          Checkbox(
            checked: customOverflowAtEnd,
            onChanged: (v) => setState(() => customOverflowAtEnd = v ?? false),
            content: const Text('overflowAtEnd'),
          ),
        ],
      ),
      const SizedBox(height: 8),
      CodeSnippetCard(
        codeSnippet:
            '''NavigationPaneDisplayMode(
position: PanePosition.${customPosition.name},
paneItemAlignment: PaneItemAlignment.${customItemAlignment.name},
isMinimal: $customIsMinimal,
isLargeIcon: $customIsLargeIcon,
showPaneItemLabel: $customShowPaneItemLabel,
showHeader: $customShowHeader,
showFooter: $customShowFooter,
overflowAtEnd: $customOverflowAtEnd,
)''',
        child: SizedBox(
          height: 420,
          child: NavigationView(
            pane: NavigationPane(
              selected: customSelectedIndex,
              onChanged: (index) => setState(() => customSelectedIndex = index),
              displayMode: customMode,
              header: const Text('Custom Header'),
              items: [
                PaneItem(
                  icon: const WindowsIcon(WindowsIcons.home),
                  selectedIcon: const WindowsIcon(WindowsIcons.home_solid),
                  title: const Text('Home'),
                  body: const _NavigationBodyItem(header: 'Home'),
                ),
                PaneItem(
                  icon: const WindowsIcon(WindowsIcons.folder),
                  title: const Text('Files'),
                  body: const _NavigationBodyItem(header: 'Files'),
                ),
                PaneItem(
                  icon: const WindowsIcon(WindowsIcons.share),
                  title: const Text('Shared'),
                  body: const _NavigationBodyItem(header: 'Shared'),
                ),
                PaneItem(
                  icon: const WindowsIcon(WindowsIcons.photo2),
                  title: const Text('Photos'),
                  body: const _NavigationBodyItem(header: 'Photos'),
                ),
                PaneItem(
                  icon: const WindowsIcon(WindowsIcons.calendar),
                  title: const Text('Calendar'),
                  body: const _NavigationBodyItem(header: 'Calendar'),
                ),
                PaneItem(
                  icon: const WindowsIcon(WindowsIcons.mail),
                  title: const Text('Mail'),
                  body: const _NavigationBodyItem(header: 'Mail'),
                ),
              ],
              footerItems: [
                PaneItem(
                  icon: const WindowsIcon(WindowsIcons.settings),
                  title: const Text('Settings'),
                  body: const _NavigationBodyItem(header: 'Settings'),
                ),
              ],
            ),
          ),
        ),
      ),
    ];
  }

  // ===========================================================================
  // Section 3: Per-Item overflowBehavior & visibleWhen Builder
  // ===========================================================================
  List buildPerItemBehaviorSection() {
    return [
      Wrap(
        runSpacing: 12,
        spacing: 12,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          InfoLabel(
            label: 'Bar Mode',
            child: ComboBox(
              value: overflowDemoMode,
              items: const [
                ComboBoxItem(
                  value: NavigationPaneDisplayMode.bottom,
                  child: Text('Bottom'),
                ),
                ComboBoxItem(
                  value: NavigationPaneDisplayMode.top,
                  child: Text('Top'),
                ),
                ComboBoxItem(
                  value: NavigationPaneDisplayMode.rail,
                  child: Text('Rail'),
                ),
              ],
              onChanged: (mode) {
                if (mode != null) setState(() => overflowDemoMode = mode);
              },
            ),
          ),
          Checkbox(
            checked: showWidgetAdapterInAllModes,
            onChanged: (v) =>
                setState(() => showWidgetAdapterInAllModes = v ?? true),
            content: const Text(
              'PaneItemWidgetAdapter visibleWhen: (mode) => true',
            ),
          ),
        ],
      ),
      const SizedBox(height: 8),
      CodeSnippetCard(
        codeSnippet:
            '''NavigationPane(
displayMode: NavigationPaneDisplayMode.${overflowDemoMode == NavigationPaneDisplayMode.bottom
                ? 'bottom'
                : overflowDemoMode == NavigationPaneDisplayMode.top
                ? 'top'
                : 'rail'},
items: [
PaneItem(
icon: const WindowsIcon(WindowsIcons.home),
title: const Text('Home (Pinned)'),
overflowBehavior: PaneItemOverflowBehavior.alwaysVisible,
body: const _NavigationBodyItem(header: 'Pinned Tab'),
),
PaneItem(
icon: const WindowsIcon(WindowsIcons.archive),
title: const Text('Archive (Overflow)'),
overflowBehavior: PaneItemOverflowBehavior.alwaysOverflow,
body: const _NavigationBodyItem(header: 'Always in Overflow'),
),
PaneItem(
icon: const WindowsIcon(WindowsIcons.document),
title: const Text('Documents (Auto)'),
body: const _NavigationBodyItem(header: 'Documents'),
),
PaneItemWidgetAdapter(
visibleWhen: $showWidgetAdapterInAllModes ? (mode) => true : null,
child: const Center(child: FlutterLogo(size: 20)),
),
],
)''',
        child: Center(
          child: SizedBox(
            width: 390,
            height: 360,
            child: NavigationView(
              pane: NavigationPane(
                selected: overflowDemoIndex,
                onChanged: (index) => setState(() => overflowDemoIndex = index),
                displayMode: overflowDemoMode,
                items: [
                  PaneItem(
                    icon: const WindowsIcon(WindowsIcons.home),
                    selectedIcon: const WindowsIcon(WindowsIcons.home_solid),
                    title: const Text('Home'),
                    overflowBehavior: PaneItemOverflowBehavior.alwaysVisible,
                    body: const _NavigationBodyItem(
                      header: 'Home (alwaysVisible)',
                      content: Text(
                        'Pinned with PaneItemOverflowBehavior.alwaysVisible so it never moves into overflow.',
                      ),
                    ),
                  ),
                  PaneItem(
                    icon: const WindowsIcon(WindowsIcons.folder),
                    title: const Text('Archive'),
                    overflowBehavior: PaneItemOverflowBehavior.alwaysOverflow,
                    body: const _NavigationBodyItem(
                      header: 'Archive (alwaysOverflow)',
                      content: Text(
                        'Configured with PaneItemOverflowBehavior.alwaysOverflow so it always appears inside the overflow menu.',
                      ),
                    ),
                  ),
                  PaneItem(
                    icon: const WindowsIcon(WindowsIcons.document),
                    title: const Text('Documents'),
                    body: const _NavigationBodyItem(header: 'Documents (auto)'),
                  ),
                  PaneItem(
                    icon: const WindowsIcon(WindowsIcons.photo2),
                    title: const Text('Photos'),
                    body: const _NavigationBodyItem(header: 'Photos (auto)'),
                  ),
                  PaneItemWidgetAdapter(
                    visibleWhen: showWidgetAdapterInAllModes
                        ? (mode) => true
                        : null,
                    child: const Center(
                      child: Tooltip(
                        message: 'Custom PaneItemWidgetAdapter',
                        child: FlutterLogo(size: 20),
                      ),
                    ),
                  ),
                ],
                footerItems: [
                  PaneItem(
                    icon: const WindowsIcon(WindowsIcons.settings),
                    title: const Text('Settings'),
                    overflowBehavior: PaneItemOverflowBehavior.alwaysVisible,
                    body: const _NavigationBodyItem(
                      header: 'Settings (alwaysVisible)',
                      content: Text(
                        'Pinned footer tab with PaneItemOverflowBehavior.alwaysVisible.',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ];
  }
}

class NavigationViewShellRoute extends StatelessWidget {
  const NavigationViewShellRoute({super.key});
  @override
  Widget build(final BuildContext context) {
    return NavigationView(
      titleBar: TitleBar(
        title: const Text('NavigationView'),
        onBackRequested: () {
          Navigator.of(context, rootNavigator: true).pop();
        },
        onDragStarted: !kIsWeb ? windowManager.startDragging : null,
      ),
      content: const ScaffoldPage(
        header: PageHeader(title: Text('New Page')),
        content: Center(child: Text('This is a new page')),
      ),
    );
  }
}

class _NavigationBodyItem extends StatelessWidget {
  const _NavigationBodyItem({this.header, this.content});
  final String? header;
  final Widget? content;
  @override
  Widget build(final BuildContext context) {
    return ScaffoldPage(
      header: PageHeader(title: Text(header ?? 'This is a header text')),
      content:
          content ??
          LayoutBuilder(
            builder: (context, constraints) {
              final isLargeScreen = constraints.maxWidth > 600;
              final crossAxisCount = isLargeScreen ? 3 : 2;
              final itemCount = isLargeScreen ? 9 : 6;
              return GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.2,
                ),
                itemCount: itemCount,
                itemBuilder: (context, index) {
                  final colors = [
                    Colors.blue.normal,
                    Colors.green.normal,
                    Colors.orange.normal,
                    Colors.purple.normal,
                    Colors.red.normal,
                    Colors.teal.normal,
                    Colors.magenta.normal,
                    Colors.yellow.normal,
                    Colors.blue.dark,
                  ];
                  final color = colors[index % colors.length];
                  return DecoratedBox(
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            WindowsIcons.circle_fill,
                            size: isLargeScreen ? 48 : 32,
                            color: Colors.white,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Item ${index + 1}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          if (isLargeScreen)
                            Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Text(
                                'Large Screen',
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.8),
                                  fontSize: 12,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
    );
  }
}

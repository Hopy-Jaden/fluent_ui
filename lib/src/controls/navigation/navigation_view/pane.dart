part of 'view.dart';

/// The width of the Compact Navigation Pane
const double kCompactNavigationPaneWidth = 50;

/// Width of a compact vertical rail when items stack icon + label vertically
const double kVerticalCompactNavigationPaneWidth = 72;

/// Height of a horizontal bar (top/bottom) when items stack icon + label vertically
const double kVerticalHorizontalNavigationPaneHeight = 64;

/// The width of the Open Navigation Pane
const double kOpenNavigationPaneWidth = 320;

/// The default maximum width for the minimal automatic display mode.
const double kCompactModeThresholdWidth = 640;

/// The default minimum width for the expanded automatic display mode.
const double kExpandedModeThresholdWidth = 1008;

/// Called when a pane item is invoked.
typedef PaneItemInvokedCallback = void Function(PaneItemInvokedEventArgs args);

/// Details about an invoked [PaneItem].
@immutable
class PaneItemInvokedEventArgs {
  /// Creates pane item invocation details.
  const PaneItemInvokedEventArgs({required this.item, required this.index});

  /// The item that was invoked.
  final PaneItem item;

  /// The effective selectable index, or `null` for a non-selecting item.
  final int? index;
}


/// Deprecated alias for [NavigationPaneDisplayMode].
@Deprecated('Use NavigationPaneDisplayMode instead')
typedef PaneDisplayMode = NavigationPaneDisplayMode;

/// Defines where a [NavigationPane] is positioned relative to the content.
enum PanePosition {
  /// Positioned on the left side of the content (vertical pane).
  left,

  /// Positioned on the right side of the content (vertical pane).
  right,

  /// Positioned above the content (horizontal bar).
  top,

  /// Positioned below the content (horizontal tab bar).
  bottom,
}

/// Defines how icon and label content inside each [PaneItem] are arranged.
enum PaneItemAlignment {
  /// Icon and label are placed side by side horizontally.
  horizontal,

  /// Label is stacked vertically below the icon.
  vertical,
}

/// Configures the layout, placement, and element visibility of a [NavigationPane].
///
/// Use built-in presets such as [auto], [adaptive], [expanded], [compact],
/// [rail], [minimal], [top], and [bottom], or construct a custom
/// [NavigationPaneDisplayMode] to mix and match properties.
///
/// Any null property in a custom [NavigationPaneDisplayMode] resolves
/// responsively using the [adaptive] breakpoints (`expanded` -> `rail` -> `bottom`).
/// 
/// ![Display Modes](https://docs.microsoft.com/en-us/windows/uwp/design/controls-and-patterns/images/displaymode-auto.png)
@immutable
class NavigationPaneDisplayMode with Diagnosticable {
  /// Where the pane is positioned relative to the content.
  final PanePosition? position;

  /// How icon and label content are aligned inside each pane item.
  final PaneItemAlignment? paneItemAlignment;

  /// Whether the pane collapses into a menu button overlay until opened.
  final bool? isMinimal;

  /// Whether pane items use larger 24px icons instead of standard 16px icons.
  final bool? isLargeIcon;

  /// Whether text labels are shown next to or below pane item icons.
  final bool? showPaneItemLabel;

  /// Whether [NavigationPane.header] and [NavigationPane.leading] are visible.
  final bool? showHeader;

  /// Whether [NavigationPane.footerItems] are visible.
  final bool? showFooter;

  /// Whether the overflow menu button (`...`) is placed after
  /// [NavigationPane.footerItems] in horizontal bars (`top` or `bottom`).
  final bool? overflowAtEnd;

  /// Creates a custom navigation pane display mode configuration.
  const NavigationPaneDisplayMode({
    this.position,
    this.paneItemAlignment,
    this.isMinimal,
    this.isLargeIcon,
    this.showPaneItemLabel,
    this.showHeader,
    this.showFooter,
    this.overflowAtEnd,
  });

  /// Let the [NavigationPane] decide what display mode should be used based on
  /// the width. This is used by default on [NavigationPane]. In Auto mode, the
  /// [NavigationPane] behave as WinUI3, adapting between [minimal] when the window is narrow, to
  /// [compact], and then [expanded] as the window gets wider.
  ///
  /// - An expanded left pane on large window widths (1008px or greater).
  /// - A left, icon-only, nav pane (LeftCompact) on medium window widths
  /// (641px to 1007px).
  /// - Only a menu button (LeftMinimal) on small window widths (640px or less).
  ///
  /// ![Automatic Display Mode](https://docs.microsoft.com/en-us/windows/apps/design/controls/images/adaptive-behavior-minimal.png)
  static const NavigationPaneDisplayMode auto = _WinUIAutoDisplayMode();

  /// Cross-platform responsive preset:
  /// [expanded] (>= 1008) -> [rail] (641–1007) -> [bottom] (<= 640).
  static const NavigationPaneDisplayMode adaptive = NavigationPaneDisplayMode();

  /// Expanded vertical pane positioned on the left of the content.
  ///
  /// Use open navigation when:
  ///   * You have 5-10 equally important top-level navigation categories.
  ///   * You want navigation categories to be very prominent, with less
  ///     space for other app content.
  ///
  /// ![Expanded Display Mode](https://docs.microsoft.com/en-us/windows/uwp/design/controls-and-patterns/images/displaymode-left.png)
  static const expanded = NavigationPaneDisplayMode(
    position: PanePosition.left,
    paneItemAlignment: PaneItemAlignment.horizontal,
    isMinimal: false,
    isLargeIcon: false,
    showPaneItemLabel: true,
    showHeader: true,
    showFooter: true,
    overflowAtEnd: false,
  );

  /// Icon-only vertical pane positioned on the left of the content until opened.
  ///
  /// ![Compact Display Mode](https://docs.microsoft.com/en-us/windows/uwp/design/controls-and-patterns/images/displaymode-leftcompact.png)
  static const compact = NavigationPaneDisplayMode(
    position: PanePosition.left,
    paneItemAlignment: PaneItemAlignment.horizontal,
    isMinimal: false,
    isLargeIcon: false,
    showPaneItemLabel: false,
    showHeader: true,
    showFooter: true,
    overflowAtEnd: false,
  );

  /// Collapses the pane into a menu toggle button until opened as an overlay. 
  /// When opened, it's positioned to the left of the content.
  ///
  /// ![Minimal Display Mode](https://docs.microsoft.com/en-us/windows/uwp/design/controls-and-patterns/images/displaymode-leftminimal.png)
  static const minimal = NavigationPaneDisplayMode(
    position: PanePosition.left,
    paneItemAlignment: PaneItemAlignment.horizontal,
    isMinimal: true,
    isLargeIcon: false,
    showPaneItemLabel: true,
    showHeader: true,
    showFooter: true,
    overflowAtEnd: false,
  );

  /// Horizontal navigation bar positioned above the content.
  ///
  /// Use top navigation when:
  ///   * You have 5 or fewer top-level navigation categories that
  ///     are equally important, and any additional top-level navigation
  ///     categories that end up in the dropdown overflow menu are
  ///     considered less important.
  ///   * You need to show all navigation options on screen.
  ///   * You want more space for your app content.
  ///   * Icons cannot clearly describe your app's navigation categories.
  ///
  /// ![Top Display Mode](https://docs.microsoft.com/en-us/windows/uwp/design/controls-and-patterns/images/displaymode-top.png)
  static const top = NavigationPaneDisplayMode(
    position: PanePosition.top,
    paneItemAlignment: PaneItemAlignment.horizontal,
    isMinimal: false,
    isLargeIcon: false,
    showPaneItemLabel: true,
    showHeader: true,
    showFooter: true,
    overflowAtEnd: false,
  );

  /// Vertical navigation rail with large icons and stacked labels below.
  static const rail = NavigationPaneDisplayMode(
    position: PanePosition.left,
    paneItemAlignment: PaneItemAlignment.vertical,
    isMinimal: false,
    isLargeIcon: true,
    showPaneItemLabel: true,
    showHeader: true,
    showFooter: true,
    overflowAtEnd: false,
  );

  /// Mobile-style horizontal bottom tab bar with large icons and stacked labels.
  static const bottom = NavigationPaneDisplayMode(
    position: PanePosition.bottom,
    paneItemAlignment: PaneItemAlignment.vertical,
    isMinimal: false,
    isLargeIcon: true,
    showPaneItemLabel: true,
    showHeader: false,
    showFooter: true,
    overflowAtEnd: true,
  );

  /// Whether [position] places the pane horizontally (`top` or `bottom`).
  bool get isHorizontalBar =>
      position == PanePosition.top || position == PanePosition.bottom;

  /// Whether [position] places the pane vertically (`left` or `right`).
  bool get isVerticalRail =>
      position == PanePosition.left || position == PanePosition.right;

  /// Resolves any null fields against [width] using the [adaptive] breakpoints.
  NavigationPaneDisplayMode resolve(
    double width, {
    double compactModeThresholdWidth = kCompactModeThresholdWidth,
    double expandedModeThresholdWidth = kExpandedModeThresholdWidth,
  }) {
    final base = width >= expandedModeThresholdWidth
        ? expanded
        : width > compactModeThresholdWidth
            ? rail
            : bottom;

    return NavigationPaneDisplayMode(
      position: position ?? base.position,
      paneItemAlignment: paneItemAlignment ?? base.paneItemAlignment,
      isMinimal: isMinimal ?? base.isMinimal,
      isLargeIcon: isLargeIcon ?? base.isLargeIcon,
      showPaneItemLabel: showPaneItemLabel ?? base.showPaneItemLabel,
      showHeader: showHeader ?? base.showHeader,
      showFooter: showFooter ?? base.showFooter,
      overflowAtEnd: overflowAtEnd ?? base.overflowAtEnd,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NavigationPaneDisplayMode &&
          runtimeType == other.runtimeType &&
          position == other.position &&
          paneItemAlignment == other.paneItemAlignment &&
          isMinimal == other.isMinimal &&
          isLargeIcon == other.isLargeIcon &&
          showPaneItemLabel == other.showPaneItemLabel &&
          showHeader == other.showHeader &&
          showFooter == other.showFooter &&
          overflowAtEnd == other.overflowAtEnd;

  @override
  int get hashCode => Object.hash(
        runtimeType,
        position,
        paneItemAlignment,
        isMinimal,
        isLargeIcon,
        showPaneItemLabel,
        showHeader,
        showFooter,
        overflowAtEnd,
      );
}

class _WinUIAutoDisplayMode extends NavigationPaneDisplayMode {
  const _WinUIAutoDisplayMode();

  @override
  NavigationPaneDisplayMode resolve(
    double width, {
    double compactModeThresholdWidth = kCompactModeThresholdWidth,
    double expandedModeThresholdWidth = kExpandedModeThresholdWidth,
  }) {
    if (width >= expandedModeThresholdWidth) return NavigationPaneDisplayMode.expanded;
    if (width > compactModeThresholdWidth) return NavigationPaneDisplayMode.compact;
    return NavigationPaneDisplayMode.minimal;
  }
}

/// The pane used by [NavigationView].
///
/// The [NavigationView] doesn't perform any navigation tasks automatically.
/// When the user taps on a navigation item, [onChanged], if non-null, is called.
///
/// See also:
///
///   * [NavigationView], used alongside this to navigate through pages
///   * [NavigationPaneDisplayMode], that defines how this pane is rendered
///   * [TitleBar], used to display the title of the pane
@immutable
class NavigationPane with Diagnosticable {
  /// Creates a navigation pane.
  ///
  /// If [selected] is non-null, [selected] must be greater or equal to 0
  NavigationPane({
    this.key,
    this.selected,
    this.onChanged,
    this.onItemPressed,
    this.onItemInvoked,
    this.size,
    this.header,
    this.items = const [],
    this.footerItems = const [],
    this.autoSuggestBox,
    this.autoSuggestBoxReplacement,
    this.displayMode = NavigationPaneDisplayMode.auto,
    this.compactModeThresholdWidth = kCompactModeThresholdWidth,
    this.expandedModeThresholdWidth = kExpandedModeThresholdWidth,
    this.toggleable = true,
    this.customPane,
    this.toggleButton = const PaneToggleButton(),
    this.toggleButtonPosition = PaneToggleButtonPreferredPosition.auto,
    this.scrollController,
    this.scrollBehavior,
    this.leading,
    this.indicator = const StickyNavigationIndicator(),
    this.acrylicDisabled,
    this.buildTopOverflowButton = defaultBuildTopOverflowButton,
  }) : assert(
         selected == null || !selected.isNegative,
         'The selected index must not be negative',
       ),
       assert(
         compactModeThresholdWidth >= 0,
         'compactModeThresholdWidth must not be negative',
       ),
       assert(
         expandedModeThresholdWidth >= compactModeThresholdWidth,
         'expandedModeThresholdWidth must be greater than or equal to compactModeThresholdWidth',
       ) {
    _buildHierarchy(items);
    _buildHierarchy(footerItems);
  }

  /// {@macro flutter.widgets.Widget.key}
  final Key? key;

  /// The key for the pane view
  late final GlobalKey paneKey = GlobalKey(
    debugLabel: 'NavigationPane paneKey#$displayMode',
  );

  /// Use this property to customize how the pane will be displayed.
  ///
  /// [NavigationPaneDisplayMode.adaptive] can be used for cross-platform
  /// adaptive navigation behavior (`expanded` -> `rail` -> `bottom`).
  /// [NavigationPaneDisplayMode.auto] can be used for legacy WinUI behavior
  /// (`expanded` -> `compact` -> `minimal`), which is used by default.
  final NavigationPaneDisplayMode displayMode;

  /// The largest width that uses [NavigationPaneDisplayMode.minimal] in
  /// [NavigationPaneDisplayMode.auto] mode (or [NavigationPaneDisplayMode.bottom]
  /// in [NavigationPaneDisplayMode.adaptive] mode).
  ///
  /// A width greater than this value and less than
  /// [expandedModeThresholdWidth] uses [NavigationPaneDisplayMode.compact] (or
  /// [NavigationPaneDisplayMode.rail] in adaptive mode). Explicit display modes
  /// ignore this value.
  final double compactModeThresholdWidth;

  /// The smallest width that uses [NavigationPaneDisplayMode.expanded] in
  /// [NavigationPaneDisplayMode.auto] and [NavigationPaneDisplayMode.adaptive]
  /// modes.
  ///
  /// Explicit display modes ignore this value.
  final double expandedModeThresholdWidth;

  /// Whether the pane can be opened interactively.
  ///
  /// When false, the default toggle button and its layout slot are removed.
  /// Compact mode remains compact and minimal mode remains closed.
  /// This differs from [toggleButton] being null, which only hides the default
  /// control and still allows programmatic pane opening.
  ///
  /// This is used when the current display mode is
  /// [NavigationPaneDisplayMode.compact] or [NavigationPaneDisplayMode.rail].
  /// If `false`, the pane will always be closed.
  final bool toggleable;

  /// Creates a Custom pane that will be used
  final NavigationPaneWidget? customPane;

  /// The menu button used by this pane.
  ///
  /// If null, no toggle button will be displayed. [PaneToggleButton] is used by
  /// default.
  ///
  /// See also:
  ///
  ///   * [toggleButtonPosition], which defines the preferred position of the toggle button.
  final Widget? toggleButton;

  /// The position of the toggle button.
  ///
  /// See also:
  ///
  ///   * [toggleButton], which defines the toggle button to use.
  final PaneToggleButtonPreferredPosition toggleButtonPosition;

  /// The size of the pane in its various mode.
  final NavigationPaneSize? size;

  /// The header of the pane.
  ///
  /// If null, the space it should have taken will be removed from
  /// the pane ([NavigationPaneDisplayMode.minimal] and [NavigationPaneDisplayMode.expanded] only).
  ///
  /// Usually a [Text], [Image] or [Icon].
  ///
  /// ![Top Pane Header](https://docs.microsoft.com/en-us/windows/uwp/design/controls-and-patterns/images/navview-freeform-header-top.png)
  /// ![Left Pane Header](https://docs.microsoft.com/en-us/windows/uwp/design/controls-and-patterns/images/navview-freeform-header-left.png)
  final Widget? header;

  /// The items used by this panel. These items are displayed before
  /// [autoSuggestBox] and [footerItems].
  ///
  /// Only [PaneItem], [PaneItemSeparator], [PaneItemHeader] and
  /// [PaneItemExpander] are accepted types. If other type is detected, an
  /// [UnsupportedError] is thrown.
  final List<NavigationPaneItem> items;

  /// The footer items used by this panel. These items are displayed at
  /// the end of the panel and they can't be overflown.
  ///
  /// Only [PaneItem], [PaneItemSeparator] and [PaneItemHeader] are
  /// accepted types. If other type is detected, an [UnsupportedError]
  /// is thrown.
  ///
  /// | Top | Left |
  /// | --- | --- |
  /// | ![Top Footer](https://docs.microsoft.com/en-us/windows/uwp/design/controls-and-patterns/images/navview-freeform-footer-top.png) | ![Left Footer](https://docs.microsoft.com/en-us/windows/uwp/design/controls-and-patterns/images/navview-freeform-footer-left.png) |
  final List<NavigationPaneItem> footerItems;

  /// An optional control to allow for app-level search. Usually
  /// an [AutoSuggestBox]
  final Widget? autoSuggestBox;

  /// Used when the current display mode is [NavigationPaneDisplayMode.compact]
  /// or [NavigationPaneDisplayMode.rail] as a replacement to [autoSuggestBox].
  /// It's only displayed if [autoSuggestBox] is non-null.
  ///
  /// It's usually an [Icon] with [FluentIcons.search] as the icon.
  final Widget? autoSuggestBoxReplacement;

  /// The current selected index.
  ///
  /// If null, none of the items is selected. If non-null, it must be
  /// a positive number.
  ///
  /// This property is called as the index of [allItems], that means it
  /// must be in the range of 0 to [allItems.length]
  ///
  /// See also:
  ///   * [allItems], a getter that merge [items] + [footerItems] into
  ///     a single list
  final int? selected;

  /// Called when the current index changes.
  final ValueChanged<int>? onChanged;

  /// Called when a selectable item is pressed.
  ///
  /// Unlike earlier releases, this also fires when the selected item is
  /// invoked again. Prefer [onItemInvoked] when the item is needed.
  final ValueChanged<int>? onItemPressed;

  /// Called whenever an enabled [PaneItem] is invoked.
  ///
  /// This is called before [onChanged]. Re-invoking the selected item calls
  /// this callback without calling [onChanged] again.
  final PaneItemInvokedCallback? onItemInvoked;

  /// The scroll controller used by the pane when [displayMode] is
  /// [NavigationPaneDisplayMode.compact], [NavigationPaneDisplayMode.rail],
  /// and [NavigationPaneDisplayMode.expanded].
  ///
  /// If null, a local scroll controller is created to control the scrolling and
  /// keep the state of the scroll when the display mode is toggled.
  final ScrollController? scrollController;

  /// The scroll behavior used by the pane when [displayMode] is
  /// [NavigationPaneDisplayMode.compact], [NavigationPaneDisplayMode.rail],
  /// and [NavigationPaneDisplayMode.expanded].
  ///
  /// If null, [NavigationViewScrollBehavior] is used.
  final ScrollBehavior? scrollBehavior;

  /// The leading Widget for the Pane.
  final Widget? leading;

  /// The navigation indicator.
  ///
  /// See also:
  ///
  ///  * [StickyNavigationIndicator], the default navigation indicator.
  ///  * [EndNavigationIndicator], the Windows 10 indicator.
  final Widget? indicator;

  /// Whether the acrylic effect is disabled for the pane.
  ///
  /// See also:
  ///
  ///   * [DisableAcrylic], which disables all the acrylic effects down the
  ///      widget tree
  final bool? acrylicDisabled;

  /// Builds the top overflow button.
  ///
  /// [defaultBuildTopOverflowButton] is used by default.
  final Widget Function(VoidCallback openFlyout) buildTopOverflowButton;

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);
    properties
      ..add(
        DiagnosticsProperty<NavigationPaneDisplayMode>(
          'displayMode',
          displayMode,
          defaultValue: NavigationPaneDisplayMode.auto,
        ),
      )
      ..add(
        IterableProperty<NavigationPaneItem>('items', items, defaultValue: []),
      )
      ..add(
        IterableProperty<NavigationPaneItem>(
          'footerItems',
          footerItems,
          defaultValue: [],
        ),
      )
      ..add(IntProperty('selected', selected, ifNull: 'none'))
      ..add(ObjectFlagProperty('onChanged', onChanged, ifNull: 'disabled'))
      ..add(
        ObjectFlagProperty('onItemPressed', onItemPressed, ifNull: 'disabled'),
      )
      ..add(
        DiagnosticsProperty<ScrollController>(
          'scrollController',
          scrollController,
        ),
      )
      ..add(DiagnosticsProperty<NavigationPaneSize>('size', size))
      ..add(ObjectFlagProperty<Widget>.has('autoSuggestBox', autoSuggestBox));
  }

  static Widget defaultBuildTopOverflowButton(VoidCallback openFlyout) {
    return Builder(
      builder: (context) {
        final mode = NavigationView.dataOf(context).displayMode;
        return PaneItem(
          icon: const WindowsIcon(
            WindowsIcons.more,
            fallbackIcon: FluentIcons.more,
          ),
          title: mode.paneItemAlignment == PaneItemAlignment.vertical
              ? Text(FluentLocalizations.of(context).moreText)
              : null,
        ).build(
          context: context,
          selected: false,
          onPressed: openFlyout,
          showTextOnTop: mode.paneItemAlignment == PaneItemAlignment.vertical,
          displayMode: mode,
          itemIndex: -1,
        );
      },
    );
  }

  bool canChangeTo(NavigationPaneItem item) {
    final index = effectiveIndexOf(item);
    return item is PaneItem &&
        item.selectsOnInvoked &&
        !index.isNegative &&
        index != selected;
  }

  /// Invokes [item] and requests selection when appropriate.
  void changeTo(NavigationPaneItem item) {
    if (item is! PaneItem || !item.enabled) return;

    final index = effectiveIndexOf(item);
    final effectiveIndex = index.isNegative ? null : index;
    onItemInvoked?.call(
      PaneItemInvokedEventArgs(item: item, index: effectiveIndex),
    );
    if (effectiveIndex != null) onItemPressed?.call(effectiveIndex);
    if (canChangeTo(item)) onChanged?.call(index);
  }

  /// A list of all of the items displayed on this pane.
  ///
  /// This includes both [items] and [footerItems], with expander children
  /// inserted at their appropriate positions in the hierarchy.
  List<NavigationPaneItem> get allItems {
    final all = <NavigationPaneItem>[];

    void traverse(
      Iterable<NavigationPaneItem> items, [
      NavigationPaneItem? parent,
    ]) {
      for (final item in items) {
        item.parent = parent;
        all.add(item);
        if (item is PaneItemExpander) traverse(item.items, item);
      }
    }

    traverse(items);
    traverse(footerItems);

    return all;
  }

  /// All the [PaneItem]s inside [allItems]
  ///
  /// Items with null [body] are excluded as they are not navigable
  /// (e.g., [PaneItemExpander] without a body that only expands/collapses).
  List<PaneItem> get effectiveItems {
    return allItems
        .where((i) => i is PaneItem && i is! PaneItemAction && i.body != null)
        .cast<PaneItem>()
        .toList();
  }

  /// Check if the provided [item] is selected on not.
  bool isSelected(NavigationPaneItem item) {
    return effectiveIndexOf(item) == selected;
  }

  /// Get the current selected item
  PaneItem get selectedItem {
    assert(selected != null, 'There is no item selected');
    return effectiveItems[selected!];
  }

  int indexOf(NavigationPaneItem item) {
    return allItems.indexOf(item);
  }

  /// Get the effective index of the navigation pane.
  int effectiveIndexOf(NavigationPaneItem item) {
    if (item is! PaneItem) return -1;
    return effectiveItems.indexOf(item);
  }

  /// Builds the hierarchy of the items.
  List<NavigationPaneItem> _buildHierarchy(
    Iterable<NavigationPaneItem> source, [
    NavigationPaneItem? parent,
  ]) {
    final result = <NavigationPaneItem>[];

    for (final item in source) {
      item.parent = parent;
      result.add(item);
      if (item is PaneItemExpander) {
        result.addAll(_buildHierarchy(item.items, item));
      }
    }
    return result;
  }

  Widget _buildItem(
    NavigationPaneItem item, {
    int depth = 0,
    bool compact = false,
  }) {
    return Builder(
      builder: (context) {
        final view = NavigationView.dataOf(context);
        if (!item.isVisibleIn(view.displayMode)) {
          return const SizedBox.shrink();
        }
        if (item is PaneItemHeader) {
          // Item Header is not visible on compact pane
          if (compact) {
            return const SizedBox.shrink();
          }
          return item.build(context, depth: depth);
        } else if (item is PaneItemSeparator) {
          return item.build(context, Axis.horizontal);
        } else if (item is PaneItem) {
          final index = effectiveIndexOf(item);
          final selected = index == view.pane?.selected;
          return FocusTraversalOrder(
            order: NumericFocusOrder(index.toDouble()),
            child: _SelectedItemKeyWrapper(
              isSelected: item is! PaneItemExpander && selected,
              child: item.build(
                context: context,
                selected: selected,
                onPressed: () => changeTo(item),
                displayMode: view.displayMode,
                itemIndex: index,
                showTextOnTop: !footerItems.contains(item),
                depth: depth,
              ),
            ),
          );
        } else if (item is PaneItemWidgetAdapter) {
          return item.build(context);
        } else {
          throw UnsupportedError(
            '${item.runtimeType} is not a supported pane item type.',
          );
        }
      },
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is NavigationPane &&
        other.key == key &&
        other.displayMode == displayMode &&
        other.compactModeThresholdWidth == compactModeThresholdWidth &&
        other.expandedModeThresholdWidth == expandedModeThresholdWidth &&
        other.toggleable == toggleable &&
        other.customPane == customPane &&
        other.toggleButton == toggleButton &&
        other.size == size &&
        other.header == header &&
        listEquals(other.items, items) &&
        listEquals(other.footerItems, footerItems) &&
        other.autoSuggestBox == autoSuggestBox &&
        other.autoSuggestBoxReplacement == autoSuggestBoxReplacement &&
        other.selected == selected &&
        other.onChanged == onChanged &&
        other.onItemPressed == onItemPressed &&
        other.onItemInvoked == onItemInvoked &&
        other.scrollController == scrollController &&
        other.indicator == indicator &&
        other.acrylicDisabled == acrylicDisabled;
  }

  @override
  int get hashCode {
    return key.hashCode ^
        displayMode.hashCode ^
        compactModeThresholdWidth.hashCode ^
        expandedModeThresholdWidth.hashCode ^
        toggleable.hashCode ^
        customPane.hashCode ^
        toggleButton.hashCode ^
        size.hashCode ^
        header.hashCode ^
        items.hashCode ^
        footerItems.hashCode ^
        autoSuggestBox.hashCode ^
        autoSuggestBoxReplacement.hashCode ^
        selected.hashCode ^
        onChanged.hashCode ^
        onItemPressed.hashCode ^
        onItemInvoked.hashCode ^
        scrollController.hashCode ^
        indicator.hashCode ^
        acrylicDisabled.hashCode;
  }
}

/// Configure the size of the pane in its various mode.
///
/// ```dart
/// NavigationView(
///   pane: NavigationPane(
///     size: NavigationPaneSize(
///       openWidth: MediaQuery.widthOf(context) / 5,
///       openMinWidth: 250,
///       openMaxWidth: 320,
///     ),
///   ),
/// )
/// ```
///
/// See also:
///
///  * [NavigationPane], which this configures the size of
///  * [NavigationView], used to display [NavigationPane]s
@immutable
class NavigationPaneSize with Diagnosticable {
  /// The height of the pane when it's in top mode.
  ///
  /// If null, 40.0 is used.
  final double? topHeight;

  /// The width of the pane when it's in compact mode.
  ///
  /// If null, 50.0 is used.
  final double? compactWidth;

  /// The width of the pane when it's open.
  ///
  /// If null, 320.0 is used.
  ///
  /// See also:
  ///
  ///  * [openMinWidth]
  ///  * [openMaxWidth]
  final double openWidth;

  /// The minimum width of the pane when it's open.
  ///
  /// If the width is smaller than [minWidth], minWidth is used as width.
  ///
  /// It must be smaller or equal to [maxWidth].
  final double? openMinWidth;

  /// The maximum width of the pane when it's open.
  ///
  /// If width is greater than maxWidth, maxWidth is used as width.
  ///
  /// It must be greater or equal to [minWidth].
  final double? openMaxWidth;

  /// The height of the header in NavigationPane.
  ///
  /// Only used when NavigationPane mode is open.
  ///
  /// If null, 40.0 is used.
  final double headerHeight;

  /// Creates a navigation pane size.
  const NavigationPaneSize({
    this.topHeight,
    this.compactWidth,
    this.openWidth = kOpenNavigationPaneWidth,
    this.openMinWidth,
    this.openMaxWidth,
    this.headerHeight = kOneLineTileHeight,
  }) : assert(
         openMinWidth == null ||
             openMaxWidth == null ||
             openMinWidth <= openMaxWidth,
         'openMinWidth must be greater than openMaxWidth',
       ),
        assert(topHeight == null || topHeight >= 0, 'topHeight must be greater than or equal to 0'),
        assert(compactWidth == null || compactWidth >= 0, 'compactWidth must be greater than or equal to 0'),
       assert(headerHeight >= 0, 'headerHeight must be greater than 0');

  /// Gets the width of the open pane with the constraints applied.
  double get openPaneWidth {
    return clampDouble(
      openWidth,
      openMinWidth ?? 0,
      openMaxWidth ?? double.infinity,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is NavigationPaneSize &&
        other.topHeight == topHeight &&
        other.compactWidth == compactWidth &&
        other.openWidth == openWidth &&
        other.openMinWidth == openMinWidth &&
        other.openMaxWidth == openMaxWidth &&
        other.headerHeight == headerHeight;
  }

  @override
  int get hashCode {
    return topHeight.hashCode ^
        compactWidth.hashCode ^
        openWidth.hashCode ^
        openMinWidth.hashCode ^
        openMaxWidth.hashCode ^
        headerHeight.hashCode;
  }

  @override
  void debugFillProperties(DiagnosticPropertiesBuilder properties) {
    super.debugFillProperties(properties);

    properties
      ..add(
        DoubleProperty(
          'topHeight',
          topHeight,
          defaultValue: kOneLineTileHeight,
        ),
      )
      ..add(
        DoubleProperty(
          'compactWidth',
          compactWidth,
          defaultValue: kCompactNavigationPaneWidth,
        ),
      )
      ..add(
        DoubleProperty(
          'openWidth',
          openWidth,
          defaultValue: kOpenNavigationPaneWidth,
        ),
      )
      ..add(DoubleProperty('openMinWidth', openMinWidth))
      ..add(DoubleProperty('openMaxWidth', openMaxWidth))
      ..add(
        DoubleProperty(
          'headerHeight',
          headerHeight,
          defaultValue: kOneLineTileHeight,
        ),
      );
  }
}

/// Data passed to custom navigation pane widgets.
class NavigationPaneWidgetData {
  /// Creates navigation pane widget data.
  const NavigationPaneWidgetData({
    required this.content,
    required this.titleBar,
    required this.scrollController,
    required this.paneKey,
    required this.listKey,
    required this.pane,
  });

  /// The main content of the navigation view.
  final Widget content;

  /// The app bar widget.
  final Widget? titleBar;

  /// The scroll controller for the pane.
  final ScrollController scrollController;

  /// The key for the pane.
  final Key paneKey;

  /// The key for the list of items.
  final GlobalKey listKey;

  /// The navigation pane configuration.
  final NavigationPane pane;
}

/// Base class for creating custom navigation panes.
///
/// ```dart
/// class CustomNavigationPane extends NavigationPaneWidget {
///   @override
///   Widget build(BuildContext context, NavigationPaneWidgetData data) {
///     return Row(
///       children: [
///         SizedBox(
///           width: 80,
///           child: ListView(
///             controller: data.scrollController,
///             children: [
///               for (final item in data.pane.effectiveItems)
///                 Button(
///                   onPressed: () => data.pane.changeTo(item),
///                   child: item.title ?? const SizedBox.shrink(),
///                 ),
///             ],
///           ),
///         ),
///         Expanded(child: data.content),
///       ],
///     );
///   }
/// }
///
/// NavigationView(
///   pane: NavigationPane(
///     customPane: CustomNavigationPane(),
///     selected: 0,
///     items: [
///       PaneItem(
///         icon: const Icon(FluentIcons.home),
///         title: const Text('Home'),
///         body: const Text('Home page'),
///       ),
///     ],
///   ),
/// );
/// ```
abstract class NavigationPaneWidget {
  /// Builds the custom navigation pane.
  Widget build(BuildContext context, NavigationPaneWidgetData data);
}

/// Wraps the child in a KeyedSubtree with the selected item key, if the item is
/// selected.
class _SelectedItemKeyWrapper extends StatelessWidget {
  const _SelectedItemKeyWrapper({
    required this.child,
    required this.isSelected,
  });

  final Widget child;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return KeyedSubtree(
      key: isSelected ? NavigationView.of(context)._selectedItemKey : null,
      child: child,
    );
  }
}

/// Creates a top navigation pane.
///
/// ![Top Pane Anatomy](https://docs.microsoft.com/en-us/windows/uwp/design/controls-and-patterns/images/navview-pane-anatomy-horizontal.png)
class _TopNavigationPane extends StatefulWidget {
  _TopNavigationPane({required this.pane}) : super(key: pane.key);

  final NavigationPane pane;

  @override
  State<_TopNavigationPane> createState() => _TopNavigationPaneState();
}

class _TopNavigationPaneState extends State<_TopNavigationPane> {
  final overflowKey = GlobalKey(debugLabel: 'TopNavigationPane overflowKey');
  final overflowController = FlyoutController();

  List<int> hiddenPaneItems = [];
  late List<int> _localItemHold;

  bool _isAlwaysOverflow(NavigationPaneItem item) =>
      item is PaneItem &&
      item.overflowBehavior == PaneItemOverflowBehavior.alwaysOverflow;

  bool _isAlwaysVisible(NavigationPaneItem item) =>
      item is PaneItem &&
      item.overflowBehavior == PaneItemOverflowBehavior.alwaysVisible;

  void generateLocalItemHold() {
    _localItemHold = List.generate(
      widget.pane.items.length,
      (index) => index,
    ).where((i) => !_isAlwaysOverflow(widget.pane.items[i])).toList();
  }

  @override
  void initState() {
    super.initState();
    generateLocalItemHold();
  }

  void _onPressed(PaneItem item) {
    widget.pane.changeTo(item);
    if (overflowController.isOpen) Navigator.of(context).pop();
  }

  Widget _buildItem(NavigationPaneItem item, double height) {
    return Builder(
      builder: (context) {
        final view = NavigationView.dataOf(context);
        if (!item.isVisibleIn(view.displayMode)) {
          return const SizedBox.shrink();
        }
        if (item is PaneItemHeader) {
          final theme = NavigationPaneTheme.of(context);
          final style =
              item.header._getProperty<TextStyle>() ??
              theme.itemHeaderTextStyle ??
              DefaultTextStyle.of(context).style;

          return Padding(
            padding: EdgeInsetsDirectional.only(
              top: (height - (style.fontSize ?? 14.0)) / 4,
            ),
            child: item.build(context),
          );
        } else {
          return widget.pane._buildItem(item);
        }
      },
    );
  }

  @override
  void dispose() {
    overflowController.dispose();
    super.dispose();
  }

  int _promotedInsertOffset = 0;

  void _promoteSelectedRootIfNeeded({int extraOffset = 0}) {
    if (widget.pane.selected == null ||
        widget.pane.selected! >= widget.pane.effectiveItems.length) {
      return;
    }
    NavigationPaneItem rootItem = widget.pane.selectedItem;
    while (rootItem.parent != null) {
      rootItem = rootItem.parent!;
    }
    final selectedItem = widget.pane.items.indexOf(rootItem);
    final holdPos = _localItemHold.indexOf(selectedItem);

    if (!selectedItem.isNegative &&
        !_isAlwaysOverflow(rootItem) &&
        !hiddenPaneItems.contains(0) &&
        hiddenPaneItems.contains(holdPos)) {
      generateLocalItemHold();

      var insertPos = hiddenPaneItems.first - 1 - extraOffset;
      while (insertPos >= 0 &&
          (widget.pane.items[_localItemHold[insertPos]] is! PaneItem ||
              _isAlwaysVisible(widget.pane.items[_localItemHold[insertPos]]))) {
        insertPos--;
      }
      if (insertPos >= 0) {
        _localItemHold
          ..remove(selectedItem)
          ..insert(insertPos, selectedItem);
      }
    }
  }

  @override
  void didUpdateWidget(covariant _TopNavigationPane oldWidget) {
    if (oldWidget.pane.items.length != widget.pane.items.length) {
      _promotedInsertOffset = 0;
      generateLocalItemHold();
    }

    if (widget.pane.selected != oldWidget.pane.selected &&
        widget.pane.selected != null) {
      _promotedInsertOffset = 0;
      _promoteSelectedRootIfNeeded();
    }

    super.didUpdateWidget(oldWidget);
  }

  void openOverflowFlyout(List<NavigationPaneItem> forcedOverflowItems) {
    final view = NavigationViewContext.of(context);
    final dynamicHidden = hiddenPaneItems.isNotEmpty
        ? _localItemHold
            .sublist(hiddenPaneItems.first)
            .map((i) => widget.pane.items[i])
            .toList()
        : const <NavigationPaneItem>[];
    final allOverflowItems = [...dynamicHidden, ...forcedOverflowItems];

    _activeOverflowExpanderNotifier.value = null;
    overflowController
        .showFlyout<void>(
          placementMode: view.displayMode.position == PanePosition.bottom
              ? FlyoutPlacementMode.topCenter
              : FlyoutPlacementMode.bottomCenter,
          forceAvailableSpace: true,
          builder: (context) {
            return NavigationViewContext.copy(
              parent: view,
              child: Builder(
                builder: (context) {
                  return MenuFlyout(
                    items: allOverflowItems
                        .map(
                          (item) => item.buildMenuFlyoutItem(context, _onPressed),
                        )
                        .toList(),
                  );
                },
              ),
            );
          },
        )
        .whenComplete(() {
          _activeOverflowExpanderNotifier.value = null;
        });
  }

  @override
  Widget build(BuildContext context) {
    assert(debugCheckHasFluentTheme(context));
    final view = NavigationView.dataOf(context);
    final showHeader = view.displayMode.showHeader ?? true;
    final showFooter = view.displayMode.showFooter ?? true;
    final defaultHeight =
        view.displayMode.paneItemAlignment == PaneItemAlignment.vertical
        ? kVerticalHorizontalNavigationPaneHeight
        : kOneLineTileHeight;
    final height = widget.pane.size?.topHeight ?? defaultHeight;

    final visibleIndices = _localItemHold
        .where((index) => widget.pane.items[index].isVisibleIn(view.displayMode))
        .toList();
    final forcedOverflowItems = widget.pane.items
        .where(
          (item) =>
              _isAlwaysOverflow(item) && item.isVisibleIn(view.displayMode),
        )
        .toList();

    return SizedBox(
      key: widget.pane.paneKey,
      height: height,
      child: FocusTraversalGroup(
        policy: OrderedTraversalPolicy(),
        child: Row(
          children: [
            if (widget.pane.leading != null && showHeader)
              Padding(
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: 8,
                  vertical: 6,
                ),
                child: widget.pane.leading,
              ),
            if (widget.pane.header != null && showHeader)
              Padding(
                padding: const EdgeInsetsDirectional.symmetric(
                  horizontal: 8,
                  vertical: 6,
                ),
                child: widget.pane.header,
              ),
            Expanded(
              child: DynamicOverflow(
                alignment: MainAxisAlignment.start,
                overflowWidgetAlignment: MainAxisAlignment.start,
                overflowWidget: FlyoutTarget(
                  key: overflowKey,
                  controller: overflowController,
                  child: widget.pane.buildTopOverflowButton(
                    () => openOverflowFlyout(forcedOverflowItems),
                  ),
                ),
                overflowChangedCallback: (hiddenItems) {
                  setState(() {
                    hiddenPaneItems = hiddenItems
                        .where((i) => i < visibleIndices.length)
                        .map((i) => _localItemHold.indexOf(visibleIndices[i]))
                        .where((i) => i >= 0)
                        .toList();

                    // If the newly promoted item is wider than the item it
                    // replaced and still overflowed, shift left by 1 more slot
                    // so it remains visible right before `...`.
                    if (widget.pane.selected != null &&
                        widget.pane.selected! <
                            widget.pane.effectiveItems.length &&
                        _promotedInsertOffset < 2) {
                      NavigationPaneItem rootItem = widget.pane.selectedItem;
                      while (rootItem.parent != null) {
                        rootItem = rootItem.parent!;
                      }
                      final selectedItem = widget.pane.items.indexOf(rootItem);
                      final holdPos = _localItemHold.indexOf(selectedItem);
                      if (!selectedItem.isNegative &&
                          !_isAlwaysOverflow(rootItem) &&
                          hiddenPaneItems.contains(holdPos) &&
                          !hiddenPaneItems.contains(0)) {
                        _promotedInsertOffset++;
                        _promoteSelectedRootIfNeeded(
                          extraOffset: _promotedInsertOffset,
                        );
                      }
                    }
                  });
                },
                children: visibleIndices.map((index) {
                  final item = widget.pane.items[index];
                  return KeyedSubtree(
                    key: ObjectKey(item),
                    child: SizedBox(
                      height: height,
                      child: _buildItem(item, height),
                    ),
                  );
                }).toList(),
              ),
            ),
            if (forcedOverflowItems.isNotEmpty && hiddenPaneItems.isEmpty)
              FlyoutTarget(
                key: overflowKey,
                controller: overflowController,
                child: widget.pane.buildTopOverflowButton(
                  () => openOverflowFlyout(forcedOverflowItems),
                ),
              ),
            if (widget.pane.autoSuggestBox != null)
              Container(
                margin: const EdgeInsetsDirectional.only(start: 30),
                constraints: const BoxConstraints(minWidth: 100, maxWidth: 215),
                child: widget.pane.autoSuggestBox,
              ),
            if (showFooter)
              ...widget.pane.footerItems.map((item) {
                return _buildItem(item, height);
              }),
          ],
        ),
      ),
    );
  }
}

class _BottomNavigationPane extends StatefulWidget {
  _BottomNavigationPane({required this.pane}) : super(key: pane.key);

  final NavigationPane pane;

  @override
  State<_BottomNavigationPane> createState() => _BottomNavigationPaneState();
}

class _BottomNavigationPaneState extends State<_BottomNavigationPane> {
  final _overflowKey = GlobalKey(debugLabel: 'BottomNavigationPane overflowKey');
  final _overflowController = FlyoutController();

  bool _isAlwaysVisible(NavigationPaneItem item) =>
      item is PaneItem &&
      item.overflowBehavior == PaneItemOverflowBehavior.alwaysVisible;

  bool _isAlwaysOverflow(NavigationPaneItem item) =>
      item is PaneItem &&
      item.overflowBehavior == PaneItemOverflowBehavior.alwaysOverflow;

  /// Returns true if [item] itself or any nested child inside a
  /// [PaneItemExpander] is currently selected in [widget.pane].
  bool _containsSelectedItem(NavigationPaneItem item) {
    final selected = widget.pane.selected;
    if (selected == null) return false;
    if (item is PaneItemExpander) {
      if (widget.pane.effectiveIndexOf(item) == selected) return true;
      return item.items.any(_containsSelectedItem);
    }
    if (item is PaneItem) {
      return widget.pane.effectiveIndexOf(item) == selected;
    }
    return false;
  }

  @override
  void dispose() {
    _overflowController.dispose();
    super.dispose();
  }

  void _onPressed(PaneItem item) {
    widget.pane.changeTo(item);
    if (_overflowController.isOpen) Navigator.of(context).pop();
  }

  void _openOverflowFlyout(List<NavigationPaneItem> hiddenItems) {
    final view = NavigationViewContext.of(context);
    _activeOverflowExpanderNotifier.value = null;
    _overflowController
        .showFlyout<void>(
          placementMode: FlyoutPlacementMode.topCenter,
          forceAvailableSpace: true,
          builder: (context) {
            return NavigationViewContext.copy(
              parent: view,
              child: Builder(
                builder: (context) {
                  return MenuFlyout(
                    items: hiddenItems
                        .map(
                          (item) => item.buildMenuFlyoutItem(context, _onPressed),
                        )
                        .toList(),
                  );
                },
              ),
            );
          },
        )
        .whenComplete(() {
          _activeOverflowExpanderNotifier.value = null;
        });
  }

  @override
  Widget build(BuildContext context) {
    assert(debugCheckHasFluentTheme(context));
    final view = NavigationView.dataOf(context);
    final showFooter = view.displayMode.showFooter ?? true;
    final overflowAtEnd = view.displayMode.overflowAtEnd ?? true;

    final defaultHeight =
        view.displayMode.paneItemAlignment == PaneItemAlignment.vertical
            ? kVerticalHorizontalNavigationPaneHeight
            : kOneLineTileHeight;
    final height = widget.pane.size?.topHeight ?? defaultHeight;

    final allCandidates = <NavigationPaneItem>[
      ...widget.pane.items,
      if (showFooter) ...widget.pane.footerItems,
    ].where((item) => item.isVisibleIn(view.displayMode)).toList();

    final pinnedItems = allCandidates.where(_isAlwaysVisible).toList();
    final forcedOverflow = allCandidates.where(_isAlwaysOverflow).toList();
    final autoItems = allCandidates
        .where((i) => !_isAlwaysVisible(i) && !_isAlwaysOverflow(i))
        .toList();

    final orderedBarCandidates = [...pinnedItems, ...autoItems];

    return SizedBox(
      key: widget.pane.paneKey,
      height: height,
      child: FocusTraversalGroup(
        policy: OrderedTraversalPolicy(),
        child: LayoutBuilder(
          builder: (context, constraints) {
            const minTabWidth = 88.0;
            const maxTabWidth = 104.0;
            final totalItems =
                orderedBarCandidates.length + forcedOverflow.length;
            final maxSlots = (constraints.maxWidth / minTabWidth)
                .floor()
                .clamp(1, totalItems.clamp(1, 100));
            final hasOverflow = totalItems > maxSlots;
            final visibleCount = hasOverflow
                ? (maxSlots - 1).clamp(1, orderedBarCandidates.length)
                : orderedBarCandidates.length;
            final barItems =
                orderedBarCandidates.take(visibleCount).toList();
            final overflowAutoItems =
                orderedBarCandidates.skip(visibleCount).toList();

            // Promote whichever item in overflowAutoItems matches
            // widget.pane.selected into the last non-pinned visible slot.
            final overflowMatchIndex = overflowAutoItems.indexWhere(
              _containsSelectedItem,
            );
            if (overflowMatchIndex >= 0) {
              final swapIndex =
                  barItems.lastIndexWhere((item) => !_isAlwaysVisible(item));
              if (swapIndex >= 0) {
                final displaced = barItems[swapIndex];
                final promoted = overflowAutoItems.removeAt(overflowMatchIndex);
                barItems[swapIndex] = promoted;
                overflowAutoItems.insert(0, displaced);
              }
            }

            final hiddenItems = [...overflowAutoItems, ...forcedOverflow];

            final overflowButton = FlyoutTarget(
              key: _overflowKey,
              controller: _overflowController,
              child: widget.pane.buildTopOverflowButton(
                () => _openOverflowFlyout(hiddenItems),
              ),
            );

            final slotCount =
                barItems.length + (hasOverflow ? 1 : 0);
            final targetBarWidth = (slotCount * maxTabWidth)
                .clamp(0.0, constraints.maxWidth);

            return Center(
              child: SizedBox(
                width: targetBarWidth,
                child: Row(
                  children: [
                    if (hasOverflow && !overflowAtEnd)
                      Expanded(
                        child: SizedBox(height: height, child: overflowButton),
                      ),
                    for (final item in barItems)
                      Expanded(
                        child: SizedBox(
                          height: height,
                          child: widget.pane._buildItem(item),
                        ),
                      ),
                    if (hasOverflow && overflowAtEnd)
                      Expanded(
                        child: SizedBox(height: height, child: overflowButton),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// Tracks the currently active/expanded [PaneItemExpander] inside an open
/// overflow flyout menu so that:
/// 1. Only one expander in the overflow menu shows the indicator pill at a time.
/// 2. The main top/bottom bar hides its indicator pill while an overflow
///    expander has active focus.
final ValueNotifier<PaneItemExpander?> _activeOverflowExpanderNotifier =
    ValueNotifier<PaneItemExpander?>(null);

class _MenuFlyoutPaneItemExpander extends MenuFlyoutItemBase {
  _MenuFlyoutPaneItemExpander({
    required this.item,
    required this.onPressed,
    required this.onItemPressed,
  });

  final PaneItemExpander item;
  final VoidCallback? onPressed;
  final ValueChanged<PaneItem> onItemPressed;

  @override
  Widget build(BuildContext context) {
    return _MenuFlyoutPaneItemExpanderWidget(
      item: item,
      onPressed: onPressed,
      onItemPressed: onItemPressed,
    );
  }
}

class _MenuFlyoutPaneItemExpanderWidget extends StatefulWidget {
  const _MenuFlyoutPaneItemExpanderWidget({
    required this.item,
    required this.onPressed,
    required this.onItemPressed,
  });

  final PaneItemExpander item;
  final VoidCallback? onPressed;
  final ValueChanged<PaneItem> onItemPressed;

  @override
  State<_MenuFlyoutPaneItemExpanderWidget> createState() =>
      _MenuFlyoutPaneItemExpanderState();
}

class _MenuFlyoutPaneItemExpanderState
    extends State<_MenuFlyoutPaneItemExpanderWidget>
    with SingleTickerProviderStateMixin {
  bool _open = false;
  late AnimationController controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 100),
  );

  bool _isMatchingItem(NavigationPaneItem a, NavigationPaneItem b) {
    if (identical(a, b)) return true;
    if (a.key != null && b.key != null) return a.key == b.key;
    if (a is PaneItem && b is PaneItem) {
      final titleA = a.title?._getProperty<String>();
      final titleB = b.title?._getProperty<String>();
      if (titleA != null && titleA.isNotEmpty && titleA == titleB) {
        return true;
      }
    }
    return false;
  }

  bool _hasSelectedDescendant(NavigationPane? pane) {
    if (pane == null ||
        pane.selected == null ||
        pane.selected! >= pane.effectiveItems.length) {
      return false;
    }
    var current = pane.selectedItem.parent;
    while (current != null) {
      if (_isMatchingItem(current, widget.item)) return true;
      current = current.parent;
    }
    return false;
  }

  void toggleOpen() {
    if (!mounted) return;
    setState(() => _open = !_open);
    if (_open) {
      _activeOverflowExpanderNotifier.value = widget.item;
      controller.forward();
    } else {
      if (_activeOverflowExpanderNotifier.value == widget.item) {
        _activeOverflowExpanderNotifier.value = null;
      }
      controller.reverse();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final theme = FluentTheme.of(context);
    controller.duration = theme.fastAnimationDuration;
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    assert(debugCheckHasFluentTheme(context));
    final theme = FluentTheme.of(context);

    return ValueListenableBuilder<PaneItemExpander?>(
      valueListenable: _activeOverflowExpanderNotifier,
      builder: (context, activeExpander, _) {
        final hasActiveOverflowExpander = activeExpander != null;
        final isThisActiveExpander = activeExpander == widget.item;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Builder(
              builder: (context) {
                final view = NavigationViewContext.of(context);
                final livePane = view.pane;
                final isSelfSelected = livePane != null &&
                    livePane.selected != null &&
                    livePane.selected! < livePane.effectiveItems.length &&
                    _isMatchingItem(livePane.selectedItem, widget.item);
                final showExpanderPill = hasActiveOverflowExpander
                    ? isThisActiveExpander
                    : (isSelfSelected || _hasSelectedDescendant(livePane));

                return widget.item
                    .copyWith(
                      trailing: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: toggleOpen,
                        child: AnimatedBuilder(
                          animation: controller,
                          builder: (context, child) => RotationTransition(
                            turns: controller.drive(
                              Tween<double>(
                                begin: _open ? 0 : 1.0,
                                end: _open ? 0.5 : 0.5,
                              ),
                            ),
                            child: child,
                          ),
                          child: const WindowsIcon(
                            WindowsIcons.chevron_down,
                            fallbackIcon: FluentIcons.chevron_down,
                            size: 10,
                          ),
                        ),
                      ),
                    )
                    .buildMenuFlyoutItem(
                      context,
                      (item) {
                        toggleOpen();
                        if (widget.item.body != null) {
                          widget.onPressed?.call();
                        }
                      },
                      showExpanderPill,
                    )
                    .build(context);
              },
            ),
            AnimatedSize(
              duration: theme.fastAnimationDuration,
              curve: Curves.easeIn,
              alignment: AlignmentDirectional.topStart,
              child: !_open
                  ? const SizedBox()
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: widget.item.items.map((item) {
                        return NavigationPaneTheme.merge(
                          data: const NavigationPaneThemeData(
                            labelPadding: EdgeInsetsDirectional.only(start: 6),
                          ),
                          child: Builder(
                            builder: (context) {
                              return item
                                  .buildMenuFlyoutItem(
                                    context,
                                    widget.onItemPressed,
                                  )
                                  .build(context);
                            },
                          ),
                        );
                      }).toList(),
                    ),
            ),
          ],
        );
      },
    );
  }
}

class _CompactNavigationPane extends StatelessWidget {
  _CompactNavigationPane({
    required this.pane,
    required this.onOpenSearch,
    required this.onAnimationEnd,
  }) : super(key: pane.key);

  final NavigationPane pane;
  final VoidCallback? onOpenSearch;
  final VoidCallback onAnimationEnd;

  @override
  Widget build(BuildContext context) {
    assert(debugCheckHasFluentTheme(context));
    final view = NavigationView.of(context);
    final data = NavigationView.dataOf(context);
    final theme = NavigationPaneTheme.of(context);
    const EdgeInsetsGeometry topPadding = EdgeInsetsDirectional.only(bottom: 6);
    final showReplacement =
        pane.autoSuggestBox != null && pane.autoSuggestBoxReplacement != null;
    final defaultWidth =
        data.displayMode.paneItemAlignment == PaneItemAlignment.vertical
            ? kVerticalCompactNavigationPaneWidth
            : kCompactNavigationPaneWidth;
    final width = pane.size?.compactWidth ?? defaultWidth;

    return AnimatedContainer(
      key: view._panelKey,
      duration: theme.animationDuration ?? Duration.zero,
      curve: theme.animationCurve ?? Curves.linear,
      width: width,
      onEnd: onAnimationEnd,
      child: Align(
        key: pane.paneKey,
        alignment: AlignmentDirectional.topCenter,
        child: Column(
          crossAxisAlignment:
              data.displayMode.paneItemAlignment == PaneItemAlignment.vertical
                  ? CrossAxisAlignment.center
                  : CrossAxisAlignment.start,
          children: [
            if (view.toggleButtonPosition == PaneToggleButtonPosition.pane)
              Padding(padding: topPadding, child: pane.toggleButton),
            if (showReplacement)
              Padding(
                padding: topPadding,
                child:
                    PaneItem(
                      title: Text(
                        FluentLocalizations.of(context).clickToSearch,
                      ),
                      icon: pane.autoSuggestBoxReplacement,
                      body: const SizedBox.shrink(),
                    ).build(
                      context: context,
                      selected: false,
                      onPressed: () {
                        onOpenSearch?.call();
                      },
                      displayMode: data.displayMode,
                      itemIndex: -1,
                    ),
              ),
            Expanded(
              child: FocusTraversalGroup(
                policy: OrderedTraversalPolicy(),
                child: ListView.builder(
                  key: view._listKey,
                  primary: true,
                  itemCount: pane.items.length,
                  itemBuilder: (context, index) =>
                      pane._buildItem(pane.items[index], compact: true),
                ),
              ),
            ),
            if (pane.footerItems.isNotEmpty &&
                (data.displayMode.showFooter ?? true))
              FocusTraversalGroup(
                policy: OrderedTraversalPolicy(),
                child: ListView(
                  key: view._secondaryListKey,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  primary: false,
                  children: pane.footerItems
                      .map((item) => pane._buildItem(item, compact: true))
                      .toList(),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _OpenNavigationPane extends StatefulWidget {
  _OpenNavigationPane({
    required this.pane,
    required this.theme,
    this.onItemSelected,
    this.initiallyOpen = false,
    this.onAnimationEnd,
    this.usePanelKey = true,
  }) : super(key: pane.key);

  final NavigationPane pane;
  final VoidCallback? onItemSelected;
  final NavigationPaneThemeData theme;
  final bool initiallyOpen;
  final VoidCallback? onAnimationEnd;

  /// Whether to use the shared [NavigationViewState._panelKey] for the
  /// internal [AnimatedContainer].
  ///
  /// When `true` (the default), the [AnimatedContainer]'s state is shared
  /// across compact and expanded modes, enabling the smooth width animation
  /// between them. Set to `false` in minimal mode to prevent the
  /// [AnimatedContainer] state from being reused when transitioning to compact
  /// mode, which would otherwise cause a spurious width animation.
  final bool usePanelKey;

  @override
  State<_OpenNavigationPane> createState() => _OpenNavigationPaneState();
}

class _OpenNavigationPaneState extends State<_OpenNavigationPane> {
  NavigationPaneThemeData get theme => widget.theme;

  @override
  void initState() {
    super.initState();
    PageStorage.of(
      context,
    ).writeState(context, true, identifier: 'openModeOpen');
  }

  @override
  Widget build(BuildContext context) {
    assert(debugCheckHasFluentTheme(context));
    final view = NavigationView.of(context);
    const EdgeInsetsGeometry topPadding = EdgeInsetsDirectional.only(bottom: 6);
    final menuButton =
        view.toggleButtonPosition == PaneToggleButtonPosition.pane
        ? Padding(padding: topPadding, child: widget.pane.toggleButton)
        : null;
    final paneWidth =
        widget.pane.size?.openPaneWidth ?? kOpenNavigationPaneWidth;
    final showHeader =
        widget.pane.header != null && (view.displayMode.showHeader ?? true);
    final showFooter =
        widget.pane.footerItems.isNotEmpty &&
        (view.displayMode.showFooter ?? true);

    var paneHeaderHeight = widget.pane.size?.headerHeight;
    if (!showHeader && menuButton == null) {
      paneHeaderHeight = 0.0;
    }

    return AnimatedContainer(
      duration: theme.animationDuration ?? Duration.zero,
      curve: theme.animationCurve ?? Curves.linear,
      key: widget.usePanelKey ? view._panelKey : null,
      width: paneWidth,
      onEnd: widget.onAnimationEnd,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                // The menu button already has the gap below it, as in the
                // compact pane, so only a header without it gets one.
                margin: widget.pane.autoSuggestBox != null
                    ? (menuButton == null ? theme.iconPadding : null)
                    : (menuButton == null && showHeader ? topPadding : null),
                height: paneHeaderHeight,
                child: showHeader
                    ? Row(
                        children: [
                          ?menuButton,
                          Expanded(
                            child: Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: Padding(
                                padding: const EdgeInsetsDirectional.only(
                                  start: 8,
                                ),
                                child: DefaultTextStyle.merge(
                                  style: theme.itemHeaderTextStyle,
                                  maxLines: 1,
                                  child: widget.pane.header!,
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    : menuButton,
              ),
              if (widget.pane.autoSuggestBox != null)
                if (width > kOpenNavigationPaneWidth / 1.5)
                  Container(
                    padding: theme.iconPadding ?? EdgeInsetsDirectional.zero,
                    height: 41,
                    alignment: AlignmentDirectional.center,
                    margin: topPadding,
                    child: widget.pane.autoSuggestBox,
                  )
                else
                  Padding(
                    padding: topPadding,
                    child:
                        PaneItem(
                          title: Text(
                            FluentLocalizations.of(context).clickToSearch,
                          ),
                          icon: widget.pane.autoSuggestBoxReplacement,
                          body: const SizedBox.shrink(),
                        ).build(
                          context: context,
                          selected: false,
                          onPressed: () {},
                          displayMode: NavigationPaneDisplayMode.compact,
                          itemIndex: -1,
                        ),
                  ),
              Expanded(
                child: FocusTraversalGroup(
                  policy: OrderedTraversalPolicy(),
                  child: ListView.builder(
                    key: view._listKey,
                    primary: true,
                    itemCount: widget.pane.items.length,
                    itemBuilder: (context, index) {
                      return widget.pane._buildItem(widget.pane.items[index]);
                    },
                  ),
                ),
              ),
              if (showFooter)
                FocusTraversalGroup(
                  policy: OrderedTraversalPolicy(),
                  child: ListView.builder(
                    key: view._secondaryListKey,
                    primary: false,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: widget.pane.footerItems.length,
                    itemBuilder: (context, index) {
                      return widget.pane._buildItem(
                        widget.pane.footerItems[index],
                      );
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

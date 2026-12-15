// import 'package:flutter/material.dart';

// class InnnerDropdown extends StatelessWidget {
//   final String? value;
//   final List<String> items;
//   final ValueChanged<String> onChanged;
//   double? size ;
//   final String hint;
//   final bool enabled;

//     InnnerDropdown({
//     super.key,
//     required this.value,
//     required this.items,
//     required this.onChanged,
//     this.size = 11,
//       this.hint = '--Select--',
//       this.enabled = true,
//   });

//   // 🔥 Yeh function click hone par screen par menu show karega
//   void _showCustomMenu(BuildContext context) async {
//     // 1. Button ka current size aur position get karna
//     final RenderBox button = context.findRenderObject() as RenderBox;
//     final RenderBox overlay = Navigator.of(context).overlay!.context.findRenderObject() as RenderBox;

//     // 2. Menu kahan khulega uski position set karna (Button ke theek neeche)
//     final RelativeRect position = RelativeRect.fromRect(
//       Rect.fromPoints(
//         button.localToGlobal(button.size.bottomLeft(Offset.zero), ancestor: overlay),
//         button.localToGlobal(button.size.bottomRight(Offset.zero), ancestor: overlay),
//       ),
//       Offset.zero & overlay.size,
//     );

//     // 3. Menu show karna
//     final selectedValue = await showMenu<String>(
//       context: context,
//       position: position,
//       color: Colors.white,
//       elevation: 0,
//       // 🔥 Yahan par hum width fixed kar rahe hain (Button ke size ke barabar)
//       constraints: BoxConstraints(
//         minWidth: button.size.width,
//         maxWidth: button.size.width,
//       ),
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(6),
//         side: BorderSide(color: Colors.grey.shade300, width: 1.5),
//       ),
//       items: items.map((item) {
//         return PopupMenuItem<String>(
//           value: item,
//           child: Text(
//             item,
//             style:  TextStyle(
//               color: Colors.black87,
//               fontSize: size == 16 ? 14 : 11,
//             ),
//           ),
//         );
//       }).toList(),
//     );

//     // 4. Agar user ne kuch select kiya h, to usko update karna
//     if (selectedValue != null) {
//       onChanged(selectedValue);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     // 🔥 GestureDetector ka use karke hum pure container ko clickable bana rahe hain
//     return GestureDetector(
//       onTap: () => _showCustomMenu(context),
//       child: Container(
//         padding: EdgeInsets.symmetric(
//           vertical: size!,
//         ),
//         width: double.infinity, // Ye space le lega apne parent (Expanded) ke hisaab se
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(6),
//           border: Border.all(color: Colors.grey.shade300),
//         ),
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 8),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Expanded(
//                 child: Text(
//                   value ?? hint,
//                   style:  TextStyle(
//                     color: !enabled
//                         ? Colors.grey.shade500
//                         : (value == null || value == hint)
//                         ? Colors.grey.shade400
//                         : Colors.black87,
//                     fontSize: size == 16 ? 14 :11,
//                     fontWeight: FontWeight.w500
//                   ),
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               ),
//                 Icon(
//                 Icons.arrow_drop_down,
//                 size: 16,
//                 color:  enabled ? Colors.grey : Colors.grey.shade400,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'dropdown_search_screen.dart';

import 'package:flutter/rendering.dart';

class InnnerDropdown extends StatefulWidget {
  final String? value;
  final List<String> items;
  final ValueChanged<String> onChanged;
  final double? size;
  final String hint;
  final bool enabled;

  const InnnerDropdown({
    super.key,
    required this.value,
    required this.items,
    required this.onChanged,
    this.size = 11,
    this.hint = '--Select--',
    this.enabled = true,
  });

  @override
  State<InnnerDropdown> createState() => _InnnerDropdownState();
}

class _InnnerDropdownState extends State<InnnerDropdown> {
  final LayerLink _layerLink = LayerLink();
  final GlobalKey _dropdownKey = GlobalKey();
  ScrollPosition? _parentScrollPosition;

  void _handleParentScroll() {
    if (_isOpen) {
      _removeOverlay();
    }
  }

  OverlayEntry? _overlayEntry;

  // Shared manager: only one dropdown can be open at a time.
  static _InnnerDropdownState? _currentlyOpen;

  bool get _isOpen => _overlayEntry != null;

  double get _fontSize => widget.size == 16 ? 14 : 11;

  double get _itemHeight => _fontSize + (widget.size! * 2) + 10;

  // void _showCustomMenu() {
  //   if (!widget.enabled) return;

  //   // Close previously opened dropdown.
  //   if (_currentlyOpen != null && _currentlyOpen != this) {
  //     _currentlyOpen!._removeOverlay();
  //   }

  //   if (_isOpen) {
  //     _removeOverlay();
  //     return;
  //   }

  //   _currentlyOpen = this;

  //   final RenderBox button =
  //       _dropdownKey.currentContext!.findRenderObject() as RenderBox;

  //   final double width = button.size.width;

  //   // Get the nearest overlay.
  //   final overlay = Overlay.of(context);

  //   final RenderBox overlayBox =
  //       overlay.context.findRenderObject() as RenderBox;

  //   // Get visible table/scrollable boundaries.
  //   final RenderObject? scrollableObject = context
  //       .findAncestorRenderObjectOfType<RenderViewport>();

  //   final RenderBox? viewportBox = scrollableObject is RenderBox
  //       ? scrollableObject
  //       : null;

  //   _overlayEntry = OverlayEntry(
  //     builder: (context) {
  //       final bool showSearch = widget.items.length > 5;

  //       return Positioned.fill(
  //         child: ClipRect(
  //           child: Stack(
  //             clipBehavior: Clip.hardEdge,
  //             children: [
  //               CompositedTransformFollower(
  //                 link: _layerLink,
  //                 showWhenUnlinked: false,
  //                 targetAnchor: Alignment.bottomLeft,
  //                 followerAnchor: Alignment.topLeft,
  //                 child: Material(
  //                   color: Colors.transparent,
  //                   child: Container(
  //                     width: width,
  //                     margin: const EdgeInsets.only(top: 2),
  //                     decoration: BoxDecoration(
  //                       color: Colors.white,
  //                       borderRadius: BorderRadius.circular(6),
  //                       border: Border.all(
  //                         color: Colors.grey.shade300,
  //                         width: 1.5,
  //                       ),
  //                     ),
  //                     child: Column(
  //                       mainAxisSize: MainAxisSize.min,
  //                       children: [
  //                         if (showSearch)
  //                           Padding(
  //                             padding: const EdgeInsets.all(8),
  //                             child: GestureDetector(
  //                               onTap: _openSearchScreen,
  //                               child: AbsorbPointer(
  //                                 child: TextField(
  //                                   readOnly: true,
  //                                   decoration: InputDecoration(
  //                                     hintText: 'Search...',
  //                                     hintStyle: TextStyle(
  //                                       fontSize: _fontSize,
  //                                       color: Colors.grey,
  //                                     ),
  //                                     prefixIcon: const Icon(
  //                                       Icons.search,
  //                                       size: 18,
  //                                       color: Colors.grey,
  //                                     ),
  //                                     contentPadding:
  //                                         const EdgeInsets.symmetric(
  //                                           horizontal: 8,
  //                                           vertical: 8,
  //                                         ),
  //                                     enabledBorder: OutlineInputBorder(
  //                                       borderRadius: BorderRadius.circular(6),
  //                                       borderSide: const BorderSide(
  //                                         color: Color.fromARGB(
  //                                           255,
  //                                           225,
  //                                           225,
  //                                           225,
  //                                         ),
  //                                       ),
  //                                     ),
  //                                     border: OutlineInputBorder(
  //                                       borderRadius: BorderRadius.circular(6),
  //                                     ),
  //                                     isDense: true,
  //                                   ),
  //                                 ),
  //                               ),
  //                             ),
  //                           ),

  //                         ConstrainedBox(
  //                           constraints: BoxConstraints(
  //                             maxHeight: _itemHeight * 5,
  //                           ),
  //                           child: ListView.builder(
  //                             shrinkWrap: true,
  //                             padding: const EdgeInsets.only(bottom: 6),
  //                             physics: const ClampingScrollPhysics(),
  //                             itemCount: widget.items.length,
  //                             itemBuilder: (context, index) {
  //                               final item = widget.items[index];

  //                               return InkWell(
  //                                 onTap: () {
  //                                   widget.onChanged(item);
  //                                   _removeOverlay();
  //                                 },
  //                                 child: Container(
  //                                   width: double.infinity,
  //                                   padding: EdgeInsets.symmetric(
  //                                     horizontal: 16,
  //                                     vertical: widget.size! + 5,
  //                                   ),
  //                                   child: Text(
  //                                     item,
  //                                     style: TextStyle(
  //                                       color: Colors.black87,
  //                                       fontSize: _fontSize,
  //                                     ),
  //                                   ),
  //                                 ),
  //                               );
  //                             },
  //                           ),
  //                         ),
  //                       ],
  //                     ),
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //       );
  //     },
  //   );

  //   overlay.insert(_overlayEntry!);
  // }

  // void _showCustomMenu() {
  //   if (!widget.enabled) return;

  //   // Close previously opened dropdown.
  //   if (_currentlyOpen != null && _currentlyOpen != this) {
  //     _currentlyOpen!._removeOverlay();
  //   }

  //   if (_isOpen) {
  //     _removeOverlay();
  //     return;
  //   }

  //   _currentlyOpen = this;

  //   final RenderBox button =
  //       _dropdownKey.currentContext!.findRenderObject() as RenderBox;

  //   final double width = button.size.width;

  //   // Get the nearest overlay.
  //   final overlay = Overlay.of(context);

  //   final RenderBox overlayBox =
  //       overlay.context.findRenderObject() as RenderBox;

  //   // Get dropdown position relative to the overlay.
  //   final Offset buttonPosition = button.localToGlobal(
  //     Offset.zero,
  //     ancestor: overlayBox,
  //   );

  //   final double buttonTop = buttonPosition.dy;
  //   final double buttonBottom = buttonTop + button.size.height;

  //   // Calculate available space above and below.
  //   final double availableBelow = overlayBox.size.height - buttonBottom;
  //   final double availableAbove = buttonTop;

  //   // Calculate required dropdown height.
  //   final bool showSearch = widget.items.length > 5;

  //   final double searchHeight = showSearch ? 65 : 0;

  //   final double desiredHeight = (_itemHeight * 5) + searchHeight;

  //   // Open above if the dropdown cannot fit below
  //   // and there is more usable space above.
  //   final bool showAbove =
  //       availableBelow < desiredHeight && availableAbove > availableBelow;

  //   final double availableSpace = showAbove ? availableAbove : availableBelow;

  //   final double menuMaxHeight = (availableSpace - 4).clamp(0.0, desiredHeight);

  //   _overlayEntry = OverlayEntry(
  //     builder: (context) {
  //       return Positioned.fill(
  //         child: ClipRect(
  //           child: Stack(
  //             clipBehavior: Clip.hardEdge,
  //             children: [
  //               CompositedTransformFollower(
  //                 link: _layerLink,
  //                 showWhenUnlinked: false,
  //                 targetAnchor: showAbove
  //                     ? Alignment.topLeft
  //                     : Alignment.bottomLeft,
  //                 followerAnchor: showAbove
  //                     ? Alignment.bottomLeft
  //                     : Alignment.topLeft,
  //                 child: Material(
  //                   color: Colors.transparent,
  //                   child: Container(
  //                     width: width,
  //                     margin: EdgeInsets.only(
  //                       top: showAbove ? 0 : 2,
  //                       bottom: showAbove ? 2 : 0,
  //                     ),
  //                     decoration: BoxDecoration(
  //                       color: Colors.white,
  //                       borderRadius: BorderRadius.circular(6),
  //                       border: Border.all(
  //                         color: Colors.grey.shade300,
  //                         width: 1.5,
  //                       ),
  //                     ),
  //                     child: ConstrainedBox(
  //                       constraints: BoxConstraints(maxHeight: menuMaxHeight),
  //                       child: Column(
  //                         mainAxisSize: MainAxisSize.min,
  //                         children: [
  //                           if (showSearch)
  //                             Padding(
  //                               padding: const EdgeInsets.all(8),
  //                               child: GestureDetector(
  //                                 onTap: _openSearchScreen,
  //                                 child: AbsorbPointer(
  //                                   child: TextField(
  //                                     readOnly: true,
  //                                     decoration: InputDecoration(
  //                                       hintText: 'Search...',
  //                                       hintStyle: TextStyle(
  //                                         fontSize: _fontSize,
  //                                         color: Colors.grey,
  //                                       ),
  //                                       prefixIcon: const Icon(
  //                                         Icons.search,
  //                                         size: 18,
  //                                         color: Colors.grey,
  //                                       ),
  //                                       contentPadding:
  //                                           const EdgeInsets.symmetric(
  //                                             horizontal: 8,
  //                                             vertical: 8,
  //                                           ),
  //                                       enabledBorder: OutlineInputBorder(
  //                                         borderRadius: BorderRadius.circular(
  //                                           6,
  //                                         ),
  //                                         borderSide: const BorderSide(
  //                                           color: Color.fromARGB(
  //                                             255,
  //                                             225,
  //                                             225,
  //                                             225,
  //                                           ),
  //                                         ),
  //                                       ),
  //                                       border: OutlineInputBorder(
  //                                         borderRadius: BorderRadius.circular(
  //                                           6,
  //                                         ),
  //                                       ),
  //                                       isDense: true,
  //                                     ),
  //                                   ),
  //                                 ),
  //                               ),
  //                             ),
  //                           Flexible(
  //                             child: ListView.builder(
  //                               shrinkWrap: true,
  //                               padding: const EdgeInsets.only(bottom: 6),
  //                               physics: const ClampingScrollPhysics(),
  //                               itemCount: widget.items.length,
  //                               itemBuilder: (context, index) {
  //                                 final item = widget.items[index];

  //                                 return InkWell(
  //                                   onTap: () {
  //                                     widget.onChanged(item);
  //                                     _removeOverlay();
  //                                   },
  //                                   child: Container(
  //                                     width: double.infinity,
  //                                     padding: EdgeInsets.symmetric(
  //                                       horizontal: 12,
  //                                       vertical: widget.size! + 5,
  //                                     ),
  //                                     child: Text(
  //                                       item,
  //                                       style: TextStyle(
  //                                         color: Colors.black87,
  //                                         fontSize: _fontSize,
  //                                       ),
  //                                     ),
  //                                   ),
  //                                 );
  //                               },
  //                             ),
  //                           ),
  //                         ],
  //                       ),
  //                     ),
  //                   ),
  //                 ),
  //               ),
  //             ],
  //           ),
  //         ),
  //       );
  //     },
  //   );

  //   overlay.insert(_overlayEntry!);
  // }

  void _showCustomMenu() {
    if (!widget.enabled) return;

    // Close previously opened dropdown.
    if (_currentlyOpen != null && _currentlyOpen != this) {
      _currentlyOpen!._removeOverlay();
    }

    if (_isOpen) {
      _removeOverlay();
      return;
    }

    final RenderBox? button =
        _dropdownKey.currentContext?.findRenderObject() as RenderBox?;

    if (button == null || !button.attached) return;

    final overlay = Overlay.of(context);

    final RenderBox overlayBox =
        overlay.context.findRenderObject() as RenderBox;

    final double width = button.size.width;

    // ------------------------------------------------
    // FIND THE NEAREST VERTICAL SCROLLABLE VIEWPORT
    // ------------------------------------------------

    final RenderObject? viewportObject = context
        .findAncestorRenderObjectOfType<RenderViewport>();

    final RenderBox? viewportBox = viewportObject is RenderBox
        ? viewportObject
        : null;

    // ------------------------------------------------
    // CALCULATE VISIBLE BOUNDARIES
    // ------------------------------------------------

    final Offset buttonPosition = button.localToGlobal(
      Offset.zero,
      ancestor: overlayBox,
    );

    final double buttonTop = buttonPosition.dy;
    final double buttonBottom = buttonTop + button.size.height;

    Rect visibleRect = Offset.zero & overlayBox.size;

    if (viewportBox != null) {
      final Offset viewportPosition = viewportBox.localToGlobal(
        Offset.zero,
        ancestor: overlayBox,
      );

      final Rect viewportRect = viewportPosition & viewportBox.size;

      visibleRect = visibleRect.intersect(viewportRect);
    }

    // Don't show dropdown if its trigger is outside the visible viewport.
    if (!visibleRect.contains(
      Offset(buttonPosition.dx, buttonTop + button.size.height / 2),
    )) {
      return;
    }

    // ------------------------------------------------
    // AVAILABLE SPACE
    // ------------------------------------------------

    final bool showSearch = widget.items.length > 5;

    final double searchHeight = showSearch ? 65 : 0;

    final double desiredHeight = (_itemHeight * 5) + searchHeight;

    final double availableBelow = visibleRect.bottom - buttonBottom;
    final double availableAbove = buttonTop - visibleRect.top;

    final bool showAbove =
        availableBelow < desiredHeight && availableAbove > availableBelow;

    final double availableSpace = showAbove ? availableAbove : availableBelow;

    final double menuMaxHeight = (availableSpace - 4).clamp(0.0, desiredHeight);

    if (menuMaxHeight <= 0) return;

    // ------------------------------------------------
    // CLOSE MENU WHEN PARENT SCROLLS
    // ------------------------------------------------

    _parentScrollPosition = Scrollable.maybeOf(context)?.position;

    _parentScrollPosition?.addListener(_handleParentScroll);

    _currentlyOpen = this;

    // ------------------------------------------------
    // CREATE OVERLAY
    // ------------------------------------------------

    _overlayEntry = OverlayEntry(
      builder: (context) {
        return Positioned.fromRect(
          rect: visibleRect,
          child: ClipRect(
            child: Stack(
              clipBehavior: Clip.hardEdge,
              children: [
                Positioned.fill(
                  child: GestureDetector(
                    behavior: HitTestBehavior.translucent,
                    onTap: _removeOverlay,
                    child: const SizedBox.expand(),
                  ),
                ),
                CompositedTransformFollower(
                  link: _layerLink,
                  showWhenUnlinked: false,
                  targetAnchor: showAbove
                      ? Alignment.topLeft
                      : Alignment.bottomLeft,
                  followerAnchor: showAbove
                      ? Alignment.bottomLeft
                      : Alignment.topLeft,
                  child: Material(
                    color: Colors.transparent,
                    child: Container(
                      width: width,
                      margin: EdgeInsets.only(
                        top: showAbove ? 0 : 2,
                        bottom: showAbove ? 2 : 0,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: Colors.grey.shade300,
                          width: 1.5,
                        ),
                      ),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxHeight: menuMaxHeight),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            if (showSearch)
                              Padding(
                                padding: const EdgeInsets.all(8),
                                child: GestureDetector(
                                  onTap: _openSearchScreen,
                                  child: AbsorbPointer(
                                    child: TextField(
                                      readOnly: true,
                                      decoration: InputDecoration(
                                        hintText: 'Search...',
                                        hintStyle: TextStyle(
                                          fontSize: _fontSize,
                                          color: Colors.grey,
                                        ),
                                        prefixIcon: const Icon(
                                          Icons.search,
                                          size: 18,
                                          color: Colors.grey,
                                        ),
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 8,
                                            ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            6,
                                          ),
                                          borderSide: const BorderSide(
                                            color: Color.fromARGB(
                                              255,
                                              225,
                                              225,
                                              225,
                                            ),
                                          ),
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(
                                            6,
                                          ),
                                        ),
                                        isDense: true,
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                            Flexible(
                              child: ListView.builder(
                                shrinkWrap: true,
                                padding: const EdgeInsets.only(bottom: 6),
                                physics: const ClampingScrollPhysics(),
                                itemCount: widget.items.length,
                                itemBuilder: (context, index) {
                                  final item = widget.items[index];

                                  return InkWell(
                                    onTap: () {
                                      widget.onChanged(item);
                                      _removeOverlay();
                                    },
                                    child: Container(
                                      width: double.infinity,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: widget.size! + 5,
                                      ),
                                      child: Text(
                                        item,
                                        style: TextStyle(
                                          color: Colors.black87,
                                          fontSize: _fontSize,
                                        ),
                                      ),
                                    ),
                                  );
                                },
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
          ),
        );
      },
    );

    overlay.insert(_overlayEntry!);
  }

  Future<void> _openSearchScreen() async {
    final selectedValue = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (context) => DropdownSearchScreen(
          items: widget.items,
          fontSize: _fontSize,
          size: widget.size!,
        ),
      ),
    );

    if (!mounted) return;

    if (selectedValue != null) {
      widget.onChanged(selectedValue);
      _removeOverlay();
    }
  }

  // void _removeOverlay() {
  //   _overlayEntry?.remove();
  //   _overlayEntry?.dispose();
  //   _overlayEntry = null;

  //   if (_currentlyOpen == this) {
  //     _currentlyOpen = null;
  //   }
  // }

  void _removeOverlay() {
    // Remove parent scroll listener.
    _parentScrollPosition?.removeListener(_handleParentScroll);
    _parentScrollPosition = null;

    // Remove dropdown overlay.
    _overlayEntry?.remove();
    _overlayEntry?.dispose();
    _overlayEntry = null;

    // Reset shared dropdown manager.
    if (_currentlyOpen == this) {
      _currentlyOpen = null;
    }
  }

  @override
  void dispose() {
    _removeOverlay();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: GestureDetector(
        key: _dropdownKey,
        onTap: _showCustomMenu,
        child: Container(
          padding: EdgeInsets.symmetric(vertical: widget.size!),
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    widget.value ?? widget.hint,
                    style: TextStyle(
                      color: !widget.enabled
                          ? Colors.grey.shade500
                          : (widget.value == null ||
                                widget.value == widget.hint)
                          ? Colors.grey.shade400
                          : Colors.black87,
                      fontSize: _fontSize,
                      fontWeight: FontWeight.w400,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Icon(
                  Icons.arrow_drop_down,
                  size: 16,
                  color: widget.enabled ? Colors.grey : Colors.grey.shade400,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Separate Search Screen

class _DropdownSearchScreen extends StatefulWidget {
  final List<String> items;
  final double fontSize;
  final double size;

  const _DropdownSearchScreen({
    required this.items,
    required this.fontSize,
    required this.size,
  });

  @override
  State<_DropdownSearchScreen> createState() => _DropdownSearchScreenState();
}

class _DropdownSearchScreenState extends State<_DropdownSearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  List<String> filteredItems = [];

  @override
  void initState() {
    super.initState();
    filteredItems = widget.items;
  }

  void _search(String query) {
    setState(() {
      filteredItems = widget.items
          .where((item) => item.toLowerCase().contains(query.toLowerCase()))
          .toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Search',
          style: TextStyle(color: Colors.black87, fontSize: 18),
        ),
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchController,
              autofocus: true,
              onChanged: _search,
              decoration: InputDecoration(
                hintText: 'Search...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    _search('');
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(6),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 12),
              itemCount: filteredItems.length,
              itemBuilder: (context, index) {
                final item = filteredItems[index];

                return InkWell(
                  onTap: () {
                    Navigator.pop(context, item);
                  },
                  child: Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: widget.size + 5,
                    ),
                    child: Text(
                      item,
                      style: TextStyle(
                        fontSize: widget.fontSize,
                        color: Colors.black87,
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
}

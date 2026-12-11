// import 'package:flutter/material.dart';
//
//
//
// import 'package:flutter/material.dart';
//
// class FunctionalDropdown extends StatefulWidget {
//   final String? value;
//   final String hint;
//   final List<String> items;
//   final ValueChanged<String?> onChanged;
//   final bool enabled; // 1. Naya parameter add kiya
//
//   const FunctionalDropdown({
//     super.key,
//     required this.value,
//      this.hint = '--Select--',
//     required this.items,
//     required this.onChanged,
//     this.enabled = true, // By default enable rahega
//   });
//
//   @override
//   State<FunctionalDropdown> createState() => _FunctionalDropdownState();
// }
//
// class _FunctionalDropdownState extends State<FunctionalDropdown> {
//   bool isExpanded = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         // 🔹 Top Field (Clickable)
//         if (!isExpanded)
//           GestureDetector(
//             // 2. Agar enabled true hai tabhi click kaam karega, warna null (click disable)
//             onTap: widget.enabled
//                 ? () {
//               setState(() {
//                 isExpanded = !isExpanded;
//               });
//             }
//                 : null,
//             child: Container(
//               padding: const EdgeInsets.only(
//                   left :  16,
//                   top: 10,
//                   bottom: 10,
//                   right : 12,
//               ),
//               decoration: BoxDecoration(
//                 // 3. Agar disable hai to background grey hoga, warna white
//                 color: widget.enabled ? Colors.white : Colors.grey.shade100,
//                 borderRadius: BorderRadius.vertical(
//                   top: const Radius.circular(8),
//                   bottom: Radius.circular(isExpanded ? 0 : 8),
//                 ),
//                 border: Border.all(color: Colors.grey.shade300, width: 1.5),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Expanded(
//                     child: Text(
//                       widget.value ?? widget.hint,
//                       style: TextStyle(
//                         // Disable hone par text bhi thoda light grey dikhega (optional but good for UX)
//                         color: !widget.enabled
//                             ? Colors.grey.shade500
//                             : (widget.value == null || widget.value == widget.hint)
//                             ? Colors.grey.shade400
//                             : Colors.black87,
//                         fontSize: 14,
//                         // fontWeight: FontWeight.w500
//                       ),
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   ),
//                   Icon(
//                     Icons.arrow_drop_down,
//                     // Disable hone par icon bhi thoda light ho jayega
//                     color: widget.enabled ? Colors.grey : Colors.grey.shade400,
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//         // 🔹 Expanded Items (Inline)
//         if (isExpanded && widget.enabled) // Safety check: Dropdown tabhi dikhega jab isExpanded aur enabled dono true hon
//           Container(
//             padding: const EdgeInsets.symmetric(vertical: 10),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(8),
//               border: Border.all(color: Colors.grey.shade300, width: 1.5),
//             ),
//             child: Column(
//               children: widget.items.asMap().entries.map((entry) {
//                 final index = entry.key;
//                 final item = entry.value;
//
//                 return InkWell(
//                   onTap: () {
//                     widget.onChanged(item);
//                     setState(() {
//                       isExpanded = false;
//                     });
//                   },
//                   child: Container(
//                     width: double.infinity,
//                     padding: EdgeInsets.only(
//                       left: 16,
//                       right: 12,
//                       top: index == 0 ? 0 : 14,
//                       bottom: index == widget.items.length - 1 ? 0 : 14,
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Expanded(
//                           child: Text(
//                             item,
//                             style: const TextStyle(fontSize: 14,),
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                         ),
//                         // 👇 Only first item gets arrow
//                         if (index == 0)
//                           const Icon(
//                             Icons.arrow_drop_up_sharp,
//                             color: Colors.grey,
//                           ),
//                       ],
//                     ),
//                   ),
//                 );
//               }).toList(),
//             ),
//           ),
//       ],
//     );
//   }
// }

// import 'package:flutter/material.dart';

// class FunctionalDropdown extends StatefulWidget {
//   final String? value;
//   final String hint;
//   final List<String> items;
//   final ValueChanged<String?> onChanged;
//   final bool enabled;

//   const FunctionalDropdown({
//     super.key,
//     required this.value,
//     this.hint = '--Select--',
//     required this.items,
//     required this.onChanged,
//     this.enabled = true,
//   });

//   @override
//   State<FunctionalDropdown> createState() => _FunctionalDropdownState();
// }

// class _FunctionalDropdownState extends State<FunctionalDropdown> {
//   // 1. Static variable jo sabhi dropdowns ke beech share hoga
//   static _FunctionalDropdownState? currentlyOpenDropdown;

//   bool isExpanded = false;

//   // 2. Dusre dropdown dwara call karne ke liye close method
//   void closeDropdown() {
//     if (mounted) {
//       setState(() {
//         isExpanded = false;
//       });
//     }
//   }

//   // 3. Dropdown ko open/close handle karne ka logic
//   void _toggleDropdown() {
//     if (!widget.enabled) return;

//     setState(() {
//       if (isExpanded) {
//         // Agar khud ko close kar rahe hain
//         isExpanded = false;
//         if (currentlyOpenDropdown == this) {
//           currentlyOpenDropdown = null;
//         }
//       } else {
//         // Agar naya dropdown open kar rahe hain, toh check karo kya koi aur open hai
//         if (currentlyOpenDropdown != null && currentlyOpenDropdown != this) {
//           // Purane wale ko close karo
//           currentlyOpenDropdown!.closeDropdown();
//         }

//         // Is wale ko open karo aur static variable mein set kar do
//         isExpanded = true;
//         currentlyOpenDropdown = this;
//       }
//     });
//   }

//   @override
//   void dispose() {
//     // Agar ye dropdown screen se hat raha hai aur yehi open tha, toh static var ko clear karein
//     if (currentlyOpenDropdown == this) {
//       currentlyOpenDropdown = null;
//     }
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         // 🔹 Top Field (Clickable)
//         if (!isExpanded)
//           GestureDetector(
//             // 4. Naya toggle logic yahan use kiya
//             onTap: _toggleDropdown,
//             child: Container(
//               padding: const EdgeInsets.only(
//                 left: 16,
//                 top: 10,
//                 bottom: 10,
//                 right: 12,
//               ),
//               decoration: BoxDecoration(
//                 color: widget.enabled ? Colors.white : Colors.grey.shade100,
//                 borderRadius: BorderRadius.vertical(
//                   top: const Radius.circular(8),
//                   bottom: Radius.circular(isExpanded ? 0 : 8),
//                 ),
//                 border: Border.all(color: Colors.grey.shade300, width: 1.5),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Expanded(
//                     child: Text(
//                       widget.value ?? widget.hint,
//                       style: TextStyle(
//                         color: !widget.enabled
//                             ? Colors.grey.shade500
//                             : (widget.value == null ||
//                                   widget.value == widget.hint)
//                             ? Colors.grey.shade400
//                             : Colors.black87,
//                         fontSize: 14,
//                       ),
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                   ),
//                   Icon(
//                     Icons.arrow_drop_down,
//                     color: widget.enabled ? Colors.grey : Colors.grey.shade400,
//                   ),
//                 ],
//               ),
//             ),
//           ),

//         // 🔹 Expanded Items (Inline)
//         if (isExpanded && widget.enabled)
//           Container(
//             padding: const EdgeInsets.symmetric(vertical: 10),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(8),
//               border: Border.all(color: Colors.grey.shade300, width: 1.5),
//             ),
//             child: Column(
//               children: widget.items.asMap().entries.map((entry) {
//                 final index = entry.key;
//                 final item = entry.value;

//                 return InkWell(
//                   onTap: () {
//                     widget.onChanged(item);
//                     // 5. Item select hone par khud ko close karein
//                     _toggleDropdown();
//                   },
//                   child: Container(
//                     width: double.infinity,
//                     padding: EdgeInsets.only(
//                       left: 16,
//                       right: 12,
//                       top: index == 0 ? 0 : 14,
//                       bottom: index == widget.items.length - 1 ? 0 : 14,
//                     ),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Expanded(
//                           child: Text(
//                             item,
//                             style: const TextStyle(fontSize: 14),
//                             overflow: TextOverflow.ellipsis,
//                           ),
//                         ),
//                         if (index == 0)
//                           const Icon(
//                             Icons.arrow_drop_up_sharp,
//                             color: Colors.grey,
//                           ),
//                       ],
//                     ),
//                   ),
//                 );
//               }).toList(),
//             ),
//           ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'dropdown_search_screen.dart';

class FunctionalDropdown extends StatefulWidget {
  static final ValueNotifier<String?> globalController = ValueNotifier<String?>(
    null,
  );

  final String? value;
  final String hint;
  final List<String> items;
  final ValueChanged<String?> onChanged;
  final bool enabled;

  const FunctionalDropdown({
    super.key,
    required this.value,
    this.hint = '--Select--',
    required this.items,
    required this.onChanged,
    this.enabled = true,
  });

  @override
  State<FunctionalDropdown> createState() => _FunctionalDropdownState();
}

class _FunctionalDropdownState extends State<FunctionalDropdown> {
  late final String _internalId;

  @override
  void initState() {
    super.initState();
    _internalId = UniqueKey().toString();
    FunctionalDropdown.globalController.addListener(_onControllerChange);
  }

  @override
  void dispose() {
    FunctionalDropdown.globalController.removeListener(_onControllerChange);

    if (isExpanded) {
      FunctionalDropdown.globalController.value = null;
    }

    super.dispose();
  }

  void _onControllerChange() {
    if (mounted) setState(() {});
  }

  bool get isExpanded =>
      FunctionalDropdown.globalController.value == _internalId;

  void _toggleDropdown() {
    if (isExpanded) {
      FunctionalDropdown.globalController.value = null;
    } else {
      FunctionalDropdown.globalController.value = _internalId;
    }
  }

  void _closeDropdown() {
    FunctionalDropdown.globalController.value = null;
  }

  Future<void> _openSearchScreen() async {
    final selectedValue = await Navigator.of(context).push<String>(
      MaterialPageRoute(
        builder: (context) =>
            DropdownSearchScreen(items: widget.items, fontSize: 14, size: 9),
      ),
    );

    if (!mounted) return;

    if (selectedValue != null) {
      widget.onChanged(selectedValue);
      _closeDropdown();
    }
  }

  @override
  Widget build(BuildContext context) {
    final showSearch = widget.items.length > 5;

    return Column(
      children: [
        // Top Field (Clickable)
        if (!isExpanded)
          GestureDetector(
            onTap: widget.enabled ? _toggleDropdown : null,
            child: Container(
              padding: const EdgeInsets.only(
                left: 16,
                top: 10,
                bottom: 10,
                right: 12,
              ),
              decoration: BoxDecoration(
                color: widget.enabled ? Colors.white : Colors.grey.shade100,
                borderRadius: BorderRadius.vertical(
                  top: const Radius.circular(8),
                  bottom: Radius.circular(isExpanded ? 0 : 8),
                ),
                border: Border.all(color: Colors.grey.shade300, width: 1.5),
              ),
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
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Icon(
                    Icons.arrow_drop_down,
                    color: widget.enabled ? Colors.grey : Colors.grey.shade400,
                  ),
                ],
              ),
            ),
          ),

        // Expanded Items (Inline)
        if (isExpanded && widget.enabled)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.shade300, width: 1.5),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Search field opens separate search screen
                if (showSearch)
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    child: GestureDetector(
                      onTap: _openSearchScreen,
                      child: AbsorbPointer(
                        child: TextField(
                          readOnly: true,
                          decoration: InputDecoration(
                            hintText: 'Search...',
                            hintStyle: const TextStyle(
                              fontSize: 13,
                              color: Colors.grey,
                            ),
                            prefixIcon: const Icon(
                              Icons.search,
                              size: 18,
                              color: Colors.grey,
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 8,
                            ),
                            isDense: true,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(6),
                              borderSide: BorderSide(
                                color: Colors.grey.shade300,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                // Options: maximum 5 visible, remaining options scroll
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 250),
                  child: ListView.builder(
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    physics: const ClampingScrollPhysics(),
                    itemCount: widget.items.length,
                    itemBuilder: (context, index) {
                      final item = widget.items[index];

                      return InkWell(
                        onTap: () {
                          widget.onChanged(item);
                          _closeDropdown();
                        },
                        child: Container(
                          width: double.infinity,
                          padding: EdgeInsets.only(
                            left: 16,
                            right: 12,
                            top: index == 0 ? 0 : 14,
                            bottom: index == widget.items.length - 1 ? 0 : 14,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  item,
                                  style: const TextStyle(fontSize: 14),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              if (index == 0)
                                GestureDetector(
                                  onTap: _closeDropdown,
                                  child: const Icon(
                                    Icons.arrow_drop_up_sharp,
                                    color: Colors.grey,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

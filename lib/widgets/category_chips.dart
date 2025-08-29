import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/news_controller.dart';

// class CategoryChips extends StatelessWidget {
//   final NewsController controller = Get.find<NewsController>();

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 60,
//       child: Obx(
//         () => ListView.builder(
//           scrollDirection: Axis.horizontal,
//           padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//           itemCount: controller.categories.length,
//           itemBuilder: (context, index) {
//             final category = controller.categories[index];
//             final isSelected =
//                 controller.selectedCategory.value == category.name;

//             return Padding(
//               padding: EdgeInsets.only(right: 8),
//               child: FilterChip(
//                 selected: isSelected,
//                 label: Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Icon(
//                       category.icon,
//                       size: 16,
//                       color: isSelected ? Colors.white : Colors.grey[600],
//                     ),
//                     SizedBox(width: 4),
//                     Text(
//                       category.displayName,
//                       style: TextStyle(
//                         color: isSelected ? Colors.white : Colors.grey[600],
//                         fontWeight: isSelected
//                             ? FontWeight.w600
//                             : FontWeight.normal,
//                       ),
//                     ),
//                   ],
//                 ),
//                 onSelected: (selected) {
//                   if (selected) {
//                     controller.selectedCategory.value =
//                       category.name; // ✅ update state
//                       controller.fetchNewsByCategory(category.name);
//                   }
//                 },
//                 backgroundColor: Colors.grey[200],
//                 selectedColor: Colors.green[600],
//                 checkmarkColor: Colors.white,
//                 elevation: isSelected ? 3 : 1,
//                 pressElevation: 2,
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }

class CategoryChips extends StatefulWidget {
  final NewsController controller = Get.find<NewsController>();

  @override
  _CategoryChipsState createState() => _CategoryChipsState();
}

class _CategoryChipsState extends State<CategoryChips> {
  String? selectedCategory;

  @override
  void initState() {
    super.initState();
    // ✅ auto pilih default category di awal
    if (widget.controller.categories.isNotEmpty) {
      selectedCategory = "general"; // atau pakai widget.controller.categories[0].name;
      widget.controller.fetchNewsByCategory(selectedCategory!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: widget.controller.categories.length,
        itemBuilder: (context, index) {
          final category = widget.controller.categories[index];
          final isSelected = selectedCategory == category.name;

          return Padding(
            padding: EdgeInsets.only(right: 8),
            child: FilterChip(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30), // makin besar makin bulat
                side: BorderSide(color: Colors.grey.shade400), // kasih border
              ),
              selected: isSelected,
              label: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    category.icon,
                    size: 16,
                    color: isSelected ? Colors.white : Colors.grey[600],
                  ),
                  SizedBox(width: 4),
                  Text(
                    category.displayName,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.grey[600],
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.normal,
                    ),
                  ),
                ],
              ),
              onSelected: (selected) {
                if (selected) {
                  setState(() {
                    selectedCategory = category.name;
                  });
                  widget.controller.fetchNewsByCategory(category.name);
                }
              },
              backgroundColor: Colors.grey[200],
              selectedColor: Colors.green[600],
              checkmarkColor: Colors.white,
              elevation: isSelected ? 3 : 1,
              pressElevation: 2,
            ),
          );
        },
      ),
    );
  }
}

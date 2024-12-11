import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import '../../constants.dart';
import '../../models/enquire.dart';
import '../../router.router.dart';
import 'item_viewmodel.dart';

class ItemScreen extends StatefulWidget {
  final String subGroup;
  final String imageUrl;
  const ItemScreen({super.key, required this.subGroup, required this.imageUrl});
  @override
  State<ItemScreen> createState() => _ItemScreenState();
}

class _ItemScreenState extends State<ItemScreen> {
  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<ItemViewModel>.reactive(
      viewModelBuilder: () => ItemViewModel(),
      onViewModelReady: (model) => model.initialise(widget.subGroup),
      builder: (context, model, child) => Scaffold(
        appBar: AppBar(
          title: const Text('Product Detail'),
          backgroundColor: Colors.blueAccent,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          actions: [
            IconButton(
                onPressed: () =>
                    Navigator.pushNamed(context, Routes.cartScreen),
                icon: const Icon(Icons.add_shopping_cart)),
            const SizedBox(width: 15),
          ],
        ),
        body: SingleChildScrollView(
          // Wrap entire body in SingleChildScrollView
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Dropdown for selecting size
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                color: Colors.grey.shade200,
                width: double.infinity,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Select by size (mm)',
                      style: TextStyle(fontSize: 16),
                    ),
                    DropdownButton<String>(
                      value: model.selectedSize,
                      items: model.sizeOptions.map((String size) {
                        return DropdownMenuItem<String>(
                          value: size,
                          child: Text(size),
                        );
                      }).toList(),
                      onChanged: (String? newValue) {
                        if (newValue != null) {
                          model.filterItemsBySize(newValue);
                        }
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              // Product Image with caching
              _buildProductImage(widget.imageUrl),
              const SizedBox(height: 16),
              // Section Title
              Center(
                child: Text(
                  model.groupName ?? "",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Product Range Section Title
              _buildSectionTitle('Product Range'),
              const SizedBox(height: 8),
              // List of Items or Empty Message
              model.isBusy
                  ? const Center(child: CircularProgressIndicator())
                  : model.filteredItems.isNotEmpty
                      ? _buildItemList(model) // Removed Expanded from here
                      : const Center(
                          child: Text(
                            'No items available.',
                            style: TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                        ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProductImage(String imageUrl) {
    return Center(
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: CachedNetworkImage(
          imageUrl: '$baseurl$imageUrl',
          fit: BoxFit.cover,
          width: 250,
          height: 200,
          placeholder: (context, url) => const Center(
              child: CircularProgressIndicator(color: Colors.blueAccent)),
          errorWidget: (context, url, error) =>
              Center(child: Image.asset('assets/images/image.png', scale: 2)),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      color: Colors.grey.shade200,
      width: double.infinity,
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildItemList(ItemViewModel model) {
    return ListView.builder(
      physics:
          const NeverScrollableScrollPhysics(), // Prevent inner scrolling, it will be handled by the outer scroll
      shrinkWrap:
          true, // This ensures the list takes up only as much space as needed
      itemCount: model.filteredItems.length,
      itemBuilder: (context, index) {
        final item = model.filteredItems[index];
        return _buildItemCard(item, index, model);
      },
    );
  }

  Widget _buildItemCard(Item item, int index, ItemViewModel model) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // // Product Image
            // ClipRRect(
            //   clipBehavior: Clip.hardEdge,
            //   borderRadius: BorderRadius.circular(18),
            //   child: CachedNetworkImage(
            //     imageUrl: item.image ?? "",
            //     width: 100,
            //     height: 100,
            //     fit: BoxFit.cover,
            //     placeholder: (context, url) => const Center(
            //         child: CircularProgressIndicator(color: Colors.blueAccent)),
            //     errorWidget: (context, url, error) => Image.asset(
            //         'assets/images/image.png',
            //         width: 100,
            //         height: 100),
            //   ),
            // ),
            // const SizedBox(width: 12),

            // Item Details & Quantity Control
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Item Name
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.itemName ?? 'Unknown',
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            color: Colors.black87,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(
                        width: 48, // enough for an icon button
                        child: IconButton(
                          icon: Icon(
                            item.selected == true
                                ? Icons.add_shopping_cart_outlined
                                : Icons.remove_shopping_cart_outlined,
                            color: item.selected == true
                                ? Colors.green
                                : Colors.grey,
                          ),
                          onPressed: () {
                            model.toggleItemSelection(index,
                                !(item.selected ?? false), item.qty ?? 1);
                          },
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Attributes
                  _attributeLabel(
                      "Item Code", item.itemCode?.toString() ?? 'N/A'),
                  // _attributeLabel("Length", item.length?.toString() ?? 'N/A'),
                  _attributeLabel("Size(mm)", item.size?.toString() ?? 'N/A'),
                  _attributeLabel("SDR", item.sdr?.toString() ?? 'N/A'),
                  _attributeLabel("Box Quantity", item.qty?.toString() ?? '0'),

                  const SizedBox(height: 12),

                  // Quantity Row
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.end,
                  //   children: [
                  //     const Text("Quantity:", style: TextStyle(fontSize: 14)),
                  //     const SizedBox(width: 8),
                  //     IconButton(
                  //       icon: const Icon(Icons.remove, color: Colors.red),
                  //       onPressed: () => model.decreaseQuantity(index),
                  //     ),
                  //     Container(
                  //       width: 45,
                  //       height: 30,
                  //       alignment: Alignment.center,
                  //       decoration: BoxDecoration(
                  //         borderRadius: BorderRadius.circular(6),
                  //         border: Border.all(color: Colors.grey.shade400),
                  //       ),
                  //       child: TextField(
                  //         controller: TextEditingController(
                  //           text: model.itemList[index].qty?.toString() ?? "0",
                  //         ),
                  //         textAlign: TextAlign.center,
                  //         style: const TextStyle(
                  //             fontSize: 14, fontWeight: FontWeight.bold),
                  //         keyboardType: TextInputType.number,
                  //         onChanged: (value) {
                  //           double? newQty = double.tryParse(value);
                  //           if (newQty != null) {
                  //             model.updateQuantity(index, newQty);
                  //           }
                  //         },
                  //         decoration: const InputDecoration(
                  //           border: InputBorder.none,
                  //           isDense: true,
                  //           contentPadding: EdgeInsets.zero,
                  //         ),
                  //       ),
                  //     ),
                  //     IconButton(
                  //       icon: const Icon(Icons.add, color: Colors.green),
                  //       onPressed: () => model.increaseQuantity(index),
                  //     ),
                  //   ],
                  // ),
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.end,
                  //   children: [
                  //     const Text("Add:", style: TextStyle(fontSize: 14)),
                  //     const SizedBox(width: 8),
                  //     Checkbox(
                  //       value:
                  //           item.selected ?? false, // fallback to false if null
                  //       onChanged: (bool? value) {
                  //         model.toggleItemSelection(
                  //             index, value ?? false, item.qty ?? 1);
                  //       },
                  //     ),
                  //   ],
                  // ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

// Helper for attribute display
  Widget _attributeLabel(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 15, color: Colors.grey),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(fontSize: 15, color: Colors.black87),
        ),
      ],
    );
  }
}

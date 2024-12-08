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
          actions:  [
            IconButton(onPressed: ()=>Navigator.pushNamed(context,Routes.cartScreen), icon: const Icon(Icons.add_shopping_cart)),
            const SizedBox(width: 15)
          ],
        ),
        body: SingleChildScrollView( // Ensures smooth scrolling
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
                  widget.subGroup,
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
                  ? _buildItemList(model)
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
          color: Colors.white, // background color (optional)
          borderRadius: BorderRadius.circular(12), // rounded corners
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.5), // shadow color
              spreadRadius: 2, // spread of shadow
              blurRadius: 5, // blur radius
              offset: const Offset(0, 3), // offset of shadow
            ),
          ],
        ),
        child: CachedNetworkImage(
          imageUrl: '$baseurl$imageUrl',
          fit: BoxFit.cover,
          width: 250,
          height: 200,
          placeholder: (context, url) => const Center(child: CircularProgressIndicator(color: Colors.blueAccent)),
          errorWidget: (context, url, error) => Center(child: Image.asset('assets/images/image.png', scale: 2)),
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
      shrinkWrap: true, // Prevent full screen occupation, limit it to content height
      itemCount: model.filteredItems.length,
      itemBuilder: (context, index) {
        final item = model.filteredItems[index];
        return _buildItemCard(item, index, model);
      },
    );
  }

  Widget _buildItemCard(Item item, int index, ItemViewModel model) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12), // Slightly more rounded corners
      ),
      elevation: 6, // Increased shadow for a more prominent look
      shadowColor: Colors.grey.shade300, // Softer shadow
      child: Padding(
        padding: const EdgeInsets.all(16.0), // Increased inner padding
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Left side: Attribute names
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Item Name:',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text('Length (m):', style: TextStyle(fontSize: 12)),
                    SizedBox(height: 4),
                    Text('Size (mm):', style: TextStyle(fontSize: 12)),
                    SizedBox(height: 4),
                    Text('Size (inch):', style: TextStyle(fontSize: 12)),
                  ],
                ),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.itemName ?? "",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                      maxLines: 1, // Prevent overflow
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item.length?.toString() ?? 'N/A',
                      style: const TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.size?.toString() ?? 'N/A',
                      style: const TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.sizeInch?.toString() ?? 'N/A',
                      style: const TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Quantity and Cart actions
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [

                IconButton(
                  icon: const Icon(Icons.remove, size: 20, color: Colors.redAccent),
                  onPressed: () => model.decreaseQuantity(index),
                ),
                Container(
                  width: 50,
                  height: 35,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Text(
                    model.itemList[index].qty?.toString() ?? "0",
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.add, size: 20, color: Colors.green),
                  onPressed: () => model.increaseQuantity(index),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

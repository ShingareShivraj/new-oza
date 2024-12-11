import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'cart_viewmodel.dart';
// Import the CartViewModel

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<CartViewModel>.reactive(
      viewModelBuilder: () => CartViewModel(),
      onViewModelReady: (model) => model.loadItems(),
      builder: (context, model, child) => Scaffold(
        appBar: AppBar(
          title: Text('Cart Items'),
          backgroundColor: Colors.blueAccent,
          actions: [
            if (model.isSelectionMode)
              TextButton(
                onPressed: model.selectAllLeads,
                child: Text(
                  model.selectedItems.length == model.filteredItems.length
                      ? "Deselect All"
                      : "Select All",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
          ],
        ),
        body: model.isBusy
            ? Center(child: CircularProgressIndicator())
            : model.filteredItems.isEmpty
            ? Center(child: Text('No items in the cart.'))
            : Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: model.filteredItems.length,
                  itemBuilder: (context, index) {
                    final item = model.filteredItems[index];
                    final isSelected =
                    model.selectedItems.contains(item);
                    return Dismissible(
                      key: Key(item.itemCode.toString()),
                      background: Container(
                        color: Colors.blueAccent.shade400,
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        alignment: Alignment.centerLeft,
                        child: const Icon(
                          Icons.delete_forever_outlined,
                          color: Colors.white,
                          size: 40,
                        ),
                      ),
                      confirmDismiss: (direction) async {
                        if (direction == DismissDirection.startToEnd) {
                          bool dismiss = await showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                content: const Text("Are you sure you want to delete the item"),
                                title: const Text("Delete Item ?"),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context, false); // Dismiss without deletion
                                    },
                                    child: const Text("No"),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context, true); // Confirm deletion
                                    },
                                    child: const Text("Yes"),
                                  ),
                                ],
                              );
                            },
                          );
                          return dismiss;
                        }
                        return null;
                      },
                      direction: DismissDirection.startToEnd,
                      onDismissed: (direction) {
                        model.deleteQuantity(index); // Delete the item from the model
                        model.saveItems(); // Save changes to SharedPreferences if necessary
                      },
                      child: Card(
                        elevation: 3,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Checkbox(
                              tristate: true,
                              value: isSelected,
                              onChanged: (bool? value) {
                                setState(() {
                                  model.isSelectionMode = true;
                                });
                                model.toggleSelection(item);
                              },
                            ),

                            // Wrap the Text widgets in an Expanded widget to take up available space
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "${item.itemName}",
                                    overflow: TextOverflow.ellipsis, // Truncate text if it's too long
                                  ),
                                  Text(
                                    "size: ${item.size}",
                                    overflow: TextOverflow.ellipsis, // Truncate text if it's too long
                                  ),
                                ],
                              ),
                            ),

                            // Use Flexible for the quantity controls to make them more adaptable
                            Flexible(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.remove, size: 20, color: Colors.redAccent),
                                    onPressed: () => model.decreaseQuantity(index),
                                  ),
                                  Text(item.qty.toString()),
                                  IconButton(
                                    icon: const Icon(Icons.add, size: 20, color: Colors.green),
                                    onPressed: () => model.increaseQuantity(index),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );


                  },
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.only(top: 16.0),
                child: ElevatedButton(
                  onPressed: () =>model.sendEnquiry(context),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50), backgroundColor: Colors.blueAccent,
                  ),
                  child: const Text(
                    'SEND ENQUIRY',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

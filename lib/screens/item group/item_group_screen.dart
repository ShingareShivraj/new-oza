import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:oza/constants.dart';
import 'package:stacked/stacked.dart';

import '../../router.router.dart';
import 'item_group_viewmodel.dart';

class ItemGroupScreen extends StatefulWidget {
  final String mainGroup;
  const ItemGroupScreen({super.key, required this.mainGroup});

  @override
  State<ItemGroupScreen> createState() => _ItemGroupScreenState();
}

class _ItemGroupScreenState extends State<ItemGroupScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<ItemGroupViewModel>.reactive(
      viewModelBuilder: () => ItemGroupViewModel(),
      onViewModelReady: (model) => model.initialise(widget.mainGroup),
      builder: (context, model, child) {
        return Scaffold(
          appBar: AppBar(
            title: _isSearching
                ? TextField(
                    controller: _searchController,
                    onChanged: (value) => model.filterItems(value),
                    autofocus: true,
                    decoration: const InputDecoration(
                      hintText: 'Search...',
                      border: InputBorder.none,
                      hintStyle: TextStyle(color: Colors.white70),
                    ),
                    style: const TextStyle(color: Colors.white),
                  )
                : Container(),
            backgroundColor: Colors.blueAccent,
            actions: [
              IconButton(
                icon: Icon(_isSearching ? Icons.close : Icons.search),
                onPressed: () {
                  setState(() {
                    if (_isSearching) {
                      _isSearching = false;
                      _searchController.clear();
                      model.clearSearch();
                    } else {
                      _isSearching = true;
                    }
                  });
                },
              ),
              IconButton(
                  onPressed: () =>
                      Navigator.pushNamed(context, Routes.cartScreen),
                  icon: const Icon(Icons.add_shopping_cart)),
            ],
          ),
          body: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(8.0),
                color: Colors.grey.shade200,
                width: double.infinity,
                child: Text(
                  widget.mainGroup,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const Divider(height: 1, color: Colors.grey),
              Expanded(
                child: model.isBusy
                    ? const Center(
                        child: CircularProgressIndicator(),
                      )
                    : model.filteredItemGroupList.isEmpty
                        ? const Center(
                            child: Text(
                              'No items found.',
                              style: TextStyle(
                                  fontSize: 18, color: Colors.black54),
                            ),
                          )
                        : GridView.builder(
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              mainAxisSpacing: 6,
                              crossAxisSpacing: 6,
                              childAspectRatio: 1.0,
                            ),
                            itemCount: model.filteredItemGroupList.length,
                            itemBuilder: (context, index) {
                              final product =
                                  model.filteredItemGroupList[index];
                              return Material(
                                color: Colors.white,
                                elevation: 3,
                                shadowColor: Colors.grey.withOpacity(0.8),
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(12),
                                  onTap: () => Navigator.pushNamed(
                                    context,
                                    Routes.itemChildGroupScreen,
                                    arguments: ItemChildGroupScreenArguments(
                                        itemGroup: product.itemGroup ?? "",
                                        mainGroup: widget.mainGroup ?? ''),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      Expanded(
                                        child: ClipRRect(
                                          child: CachedNetworkImage(
                                            imageUrl:
                                                '$baseurl${product.image}',
                                            fit: BoxFit.cover,
                                            placeholder: (context, url) =>
                                                Center(
                                              child: CircularProgressIndicator(
                                                color: Colors.blueAccent,
                                              ),
                                            ),
                                            errorWidget:
                                                (context, url, error) => Center(
                                              child: Image.asset(
                                                'assets/images/image.png',
                                                fit: BoxFit.cover,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Text(
                                          product.itemGroup ?? "Item Name",
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black87,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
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
        );
      },
    );
  }
}

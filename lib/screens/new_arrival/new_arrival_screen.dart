import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:oza/themes/app_bar_logo.dart';
import 'package:stacked/stacked.dart';

import '../../constants.dart';
import '../../router.router.dart';
import 'new_arrival_viewmodel.dart';

class NewArrivalScreen extends StatefulWidget {
  const NewArrivalScreen({super.key,});

  @override
  State<NewArrivalScreen> createState() => _NewArrivalScreenState();
}

class _NewArrivalScreenState extends State<NewArrivalScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<NewArrivalViewModel>.reactive(
      viewModelBuilder: () => NewArrivalViewModel(),
      onViewModelReady: (model) => model.initialise(),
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
                : LogoContainer(),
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

            ],
          ),
          body: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(8.0),
                color: Colors.grey.shade200,
                width: double.infinity,
                child:
              Text(
                'New Arrivals',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),),
              const Divider(height: 1, color: Colors.grey),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: model.isBusy
                      ? const Center(child: CircularProgressIndicator())
                      : model.filteredItemSubGroupList.isEmpty
                      ? const Center(
                    child: Text(
                      'No items found.',
                      style: TextStyle(fontSize: 18, color: Colors.black54),
                    ),
                  )
                      : GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 6,
                      crossAxisSpacing: 6,
                      childAspectRatio: 0.7, // Adjusted for taller image
                    ),
                    itemCount: model.filteredItemSubGroupList.length,
                    itemBuilder: (context, index) {
                      final product = model.filteredItemSubGroupList[index];
                      return Material(
                        color: Colors.white,

                        elevation: 3,
                        shadowColor: Colors.grey.withOpacity(0.8),
                        child: InkWell(

                          onTap: (){},
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(
                                child: ClipRRect(

                                  child: CachedNetworkImage(
                                    imageUrl: '$baseurl${product.image}',
                                    fit: BoxFit.cover,
                                    placeholder: (context, url) => const Center(
                                      child: CircularProgressIndicator(
                                        color: Colors.blueAccent,
                                      ),
                                    ),
                                    errorWidget: (context, url, error) => Center(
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
                                  product.itemName ?? "Item Name",
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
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
              ),
            ],
          ),
        );
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'office_locator_viewmodel.dart';

class OfficeLocator extends StatefulWidget {
  const OfficeLocator({super.key});

  @override
  State<OfficeLocator> createState() => _OfficeLocatorState();
}

class _OfficeLocatorState extends State<OfficeLocator> {
  // Track which index is expanded
  int? expandedIndex;

  @override
  Widget build(BuildContext context) {
    return ViewModelBuilder<OfficeLocatorViewModel>.reactive(
      viewModelBuilder: () => OfficeLocatorViewModel(),
      onViewModelReady: (model) => model.initialise(),
      builder: (context, model, child) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Distributor Locator'),
            backgroundColor: Colors.blueAccent,
          ),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8),
                child: Row(
                  children: [
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value:
                            null, // You can bind this to a selectedCity field in the ViewModel
                        items: model.cityList
                            .map((city) => DropdownMenuItem(
                                  value: city,
                                  child: Text(city),
                                ))
                            .toList(),
                        onChanged: (value) {
                          if (value != null) model.filterByCity(value);
                        },
                        decoration: InputDecoration(
                          hintText: 'Select City',
                          prefixIcon: const Icon(Icons.location_city),
                          contentPadding: const EdgeInsets.all(10),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value:
                            null, // Bind to a selectedState field if you want persistence
                        items: model.stateList
                            .map((state) => DropdownMenuItem(
                                  value: state,
                                  child: Text(state),
                                ))
                            .toList(),
                        onChanged: (value) {
                          if (value != null) model.filterByState(value);
                        },
                        decoration: InputDecoration(
                          hintText: 'Select State',
                          prefixIcon: const Icon(Icons.map),
                          contentPadding: const EdgeInsets.all(10),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: model.isBusy
                    ? const Center(
                        child: CircularProgressIndicator(),
                      )
                    : model.filteredOfficeList.isEmpty
                        ? const Center(
                            child: Text(
                              'No locator found.',
                              style: TextStyle(
                                  fontSize: 18, color: Colors.black54),
                            ),
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 8),
                            itemCount: model.filteredOfficeList.length,
                            itemBuilder: (context, index) {
                              final office = model.filteredOfficeList[index];
                              final isExpanded = expandedIndex == index;

                              return Card(
                                margin: const EdgeInsets.symmetric(vertical: 8),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                elevation: 3,
                                shadowColor: Colors.black,
                                child: Column(
                                  children: [
                                    ListTile(
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                              horizontal: 16, vertical: 10),
                                      title: Text(
                                        office.officeName ?? 'No Name',
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                              fontWeight: FontWeight.w600,
                                            ),
                                      ),
                                      subtitle: Text(
                                        '${office.city}, ${office.state}',
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                              color: Colors.grey[600],
                                            ),
                                      ),
                                      trailing: Icon(
                                        isExpanded
                                            ? Icons.keyboard_arrow_up
                                            : Icons.keyboard_arrow_down,
                                        color: Colors.grey[700],
                                        size: 28,
                                      ),
                                      onTap: () {
                                        setState(() {
                                          expandedIndex =
                                              isExpanded ? null : index;
                                        });
                                      },
                                    ),
                                    AnimatedCrossFade(
                                      firstChild: const SizedBox.shrink(),
                                      secondChild: Padding(
                                        padding: const EdgeInsets.fromLTRB(
                                            16, 0, 16, 16),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const Divider(thickness: 1),
                                            _infoRow(Icons.person,
                                                office.contactPerson ?? 'N/A'),
                                            _infoRow(Icons.phone,
                                                office.contactNumber ?? 'N/A'),
                                            _infoRow(Icons.email,
                                                office.emailAddress ?? 'N/A'),
                                            _infoRow(
                                              Icons.location_on,
                                              "${office.addressLine1 ?? ''}${office.addressLine2 != null && office.addressLine2!.isNotEmpty ? ', ${office.addressLine2}' : ''}",
                                            ),
                                          ],
                                        ),
                                      ),
                                      crossFadeState: isExpanded
                                          ? CrossFadeState.showSecond
                                          : CrossFadeState.showFirst,
                                      duration:
                                          const Duration(milliseconds: 300),
                                    ),
                                  ],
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

  Widget _infoRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.blueGrey[600]),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}

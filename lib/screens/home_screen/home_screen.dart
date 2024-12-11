import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:oza/constants.dart';
import 'package:oza/themes/app_bar_logo.dart';
import 'package:oza/themes/drawer.dart';
import 'package:stacked/stacked.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart'; // Import the package for responsive design
import '../../router.router.dart';
import 'home_viewmodel.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize ScreenUtil to handle responsive layout
    ScreenUtil.init(context,
        designSize: const Size(375, 812), minTextAdapt: true);

    return WillPopScope(
      onWillPop: () async {
        return (await showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  title: const Text("Exit"),
                  content: const Text("Do you really want to exit the app?"),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(context)
                          .pop(false), // Return false if "No"
                      child: const Text("No"),
                    ),
                    TextButton(
                      onPressed: () => Navigator.of(context)
                          .pop(true), // Return true if "Yes"
                      child: const Text("Yes"),
                    ),
                  ],
                );
              },
            )) ??
            false;
      },
      child: ViewModelBuilder<HomeViewModel>.reactive(
        viewModelBuilder: () => HomeViewModel(),
        onViewModelReady: (model) => model.initialise(),
        builder: (context, model, child) => Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.blueAccent,
            title: Text(
              "Home",
              style: TextStyle(
                fontSize: 18.sp, // Responsive font size
              ),
            ),
            actions: [
              IconButton(
                onPressed: () =>
                    Navigator.pushNamed(context, Routes.cartScreen),
                icon: const Icon(Icons.add_shopping_cart),
              ),
              const SizedBox(width: 10),
              IconButton(
                onPressed: () =>
                    Navigator.pushNamed(context, Routes.notificationScreen),
                icon: const Icon(Icons.notifications_active),
              ),
            ],
          ),
          drawer: myDrawer(context),
          body: model.isBusy
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                  child: Container(
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage('assets/images/background.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Column(
                      children: [
                        // CarouselSlider for images
                        model.carouselImages.isNotEmpty
                            ? CarouselSlider(
                                items: model.carouselImages.map((url) {
                                  return Image.asset(
                                    url,
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                  );
                                }).toList(),
                                options: CarouselOptions(
                                  aspectRatio: 16 / 9,
                                  viewportFraction: 1,
                                  initialPage: 0,
                                  enableInfiniteScroll: true,
                                  reverse: false,
                                  autoPlay: true,
                                  autoPlayInterval: const Duration(seconds: 3),
                                  autoPlayAnimationDuration:
                                      const Duration(milliseconds: 800),
                                  autoPlayCurve: Curves.fastOutSlowIn,
                                  enlargeCenterPage: false,
                                  scrollDirection: Axis.horizontal,
                                  height:
                                      250.h, // Responsive height for carousel
                                  onPageChanged: (index, reason) {
                                    model.updateCarouselIndex(index);
                                  },
                                ),
                              )
                            : Center(
                                child: Text(
                                  "No carousel images available.",
                                  style: TextStyle(
                                      color: Colors.white, fontSize: 16.sp),
                                ),
                              ),

                        // Main Content ListView
                        ListView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          shrinkWrap:
                              true, // Allows scrolling without taking extra space
                          itemCount: model.mainGroup.length,
                          itemBuilder: (context, index) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                InkWell(
                                  onTap: () => Navigator.pushNamed(
                                    context,
                                    Routes.itemGroupScreen,
                                    arguments: ItemGroupScreenArguments(
                                      mainGroup:
                                          model.mainGroup[index].mainGroup ??
                                              "",
                                    ),
                                  ),
                                  child: Container(
                                    alignment: Alignment.center,
                                    height: 120.h, // Responsive height
                                    width: double.infinity,
                                    padding: EdgeInsets.symmetric(
                                        vertical: 16.h, horizontal: 24.w),
                                    decoration: BoxDecoration(
                                      color: Colors.grey.shade800
                                          .withOpacity(0.932),
                                      // Rounded corners
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                          model.mainGroup[index].mainGroup ??
                                              "",
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize:
                                                16.sp, // Responsive font size
                                          ),
                                          textAlign: TextAlign.center,
                                        ),
                                        SizedBox(height: 8.h),
                                        Text(
                                          model.mainGroup[index].description ??
                                              "",
                                          style: TextStyle(
                                            color: Colors.white70,
                                            fontSize:
                                                15.sp, // Responsive font size
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Divider(
                                  color: Colors.grey,
                                  thickness: 1,
                                  height: 1.h, // Responsive divider thickness
                                ),
                              ],
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}

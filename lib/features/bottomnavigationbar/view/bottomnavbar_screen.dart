import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:proaims__project/features/bottomnavigationbar/controller/bottomnavbar_allproduct_controller.dart';
import 'package:proaims__project/features/bottomnavigationbar/controller/bottomnavbar_catogary_controller.dart';
import 'package:proaims__project/features/bottomnavigationbar/model/allproduct_modelclass.dart';
import 'package:proaims__project/features/bottomnavigationbar/model/category_modelclass.dart';

class BottomnavbarScreen extends StatefulWidget {
  const BottomnavbarScreen({super.key});

  @override
  State<BottomnavbarScreen> createState() => _BottomnavbarScreenState();
}

class _BottomnavbarScreenState extends State<BottomnavbarScreen> {
  final BottomnavbarController controller = BottomnavbarController();
  final BottomnavbarAllproductController allproductcontroller =
      BottomnavbarAllproductController();
  AllProductModelClass? allproducts;
  CategoryModelClass? categoryProducts;
  int selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    categoryFetch();
    allproductFetch();
  }

  Future<void> categoryFetch() async {
    categoryProducts = await controller.categoryFetch();

    setState(() {});
  }

  Future<void> allproductFetch() async {
    allproducts = await allproductcontroller.allproductFetch();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Icon(Icons.menu_rounded, color: Colors.white),
        centerTitle: true,
        title: Container(
          height: 30,
          width: 50,
          decoration: BoxDecoration(
            image: DecorationImage(
              fit: BoxFit.contain,
              image: AssetImage(
                "asset/images/ccf0080063aea4a1f89d08ac5110792cb95fcaa8.png",
              ),
            ),
          ),
        ),
        actions: [
          Icon(Icons.notifications, color: Colors.white),
          SizedBox(width: 10),
        ],
        backgroundColor: const Color(0xFF0A372F),
      ),
      body: ListView(
        children: [
          /// Banner Section
          Stack(
            children: [
              Container(width: double.infinity, height: 200),

              // Container(
              //   decoration: BoxDecoration(
              //     image: DecorationImage(
              //       fit: BoxFit.cover,
              //       image: AssetImage("asset/images/oic1.png"),
              //     ),
              //   ),
              //   width: double.infinity,
              //   height: 150,
              //   // color: const Color.fromARGB(255, 172, 171, 165),
              // ),

              /// Dynamic Carousel Slider Banner
              CarouselSlider(
                options: CarouselOptions(
                  height: 180.0, // Height of the carousel
                  enlargeCenterPage:
                      true, // Makes the center image pop out slightly
                  autoPlay: true, // Enables automatic sliding
                  aspectRatio: 20 / 10, // Standard widescreen ratio
                  autoPlayInterval: const Duration(seconds: 3),
                  autoPlayAnimationDuration: const Duration(milliseconds: 800),
                  autoPlayCurve: Curves.fastOutSlowIn,
                  viewportFraction:
                      2.7, // Shows a tiny peek of the next/prev items
                ),
                items:
                    [
                      // Banner 1
                      "asset/images/oic1.png",
                      // Banner 2
                      "asset/images/ca377344d9104e313ec6204bdcbcac090f8894e3.jpg",
                    ].map((imagePath) {
                      return Builder(
                        builder: (BuildContext context) {
                          return Container(
                            width: MediaQuery.of(context).size.width,
                            margin: const EdgeInsets.symmetric(horizontal: 2),
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                fit: BoxFit.fill,
                                image: AssetImage(imagePath),
                              ),
                            ),
                          );
                        },
                      );
                    }).toList(),
              ),

              Positioned(
                left: 10,
                right: 10,
                bottom: 1,
                child: Container(
                  padding: const EdgeInsets.all(5),
                  height: 60,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF7BF97),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      /// Left Section
                      Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: AssetImage(
                                  "asset/images/529ecc2d63aab8084d5b0a9efa4ff4764acd2084.png",
                                ),
                              ),
                            ),
                            height: 40,
                            width: 40,
                          ),

                          const SizedBox(width: 8),

                          const Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Gold Rate",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                "01 January 2025",
                                style: TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ],
                      ),

                      const SizedBox(width: 12),

                      /// Vertical Divider
                      Container(height: 40, width: 1, color: Colors.black54),

                      const Spacer(),

                      /// Price 1
                      const Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "45637",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text("1 Gram"),
                        ],
                      ),

                      const SizedBox(width: 15),

                      /// Price 2
                      const Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            "5555637",
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text("8 Gram"),
                        ],
                      ),

                      const SizedBox(width: 5),

                      /// Last Section
                      const Row(
                        children: [
                          Text(
                            "100",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 10,
                            ),
                          ),
                          Icon(Icons.arrow_drop_up),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const Padding(
            padding: EdgeInsets.all(10),
            child: Text(
              "Categories",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          /// Horizontal Categories
          SizedBox(
            height: 90,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categoryProducts != null
                  ? categoryProducts!.data!.categoryList!.length
                  : 2,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Column(
                    children: [
                      Container(
                        height: 60,
                        width: 60,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          image: DecorationImage(
                            image: AssetImage(
                              categoryProducts!
                                  .data!
                                  .categoryList![index]
                                  .categoryImage!,
                            ),
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        categoryProducts != null
                            ? categoryProducts!
                                  .data!
                                  .categoryList![index]
                                  .category
                                  .toString()
                            : "",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          /// Banner Image
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              children: [
                Container(
                  height: 150,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      fit: BoxFit.cover,
                      image: AssetImage(
                        "asset/images/ca377344d9104e313ec6204bdcbcac090f8894e3.jpg",
                      ),
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  "A Promise Sealed In Sparkle.",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),

          const Padding(
            padding: EdgeInsets.all(10),
            child: Text(
              "Collections",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),

          /// GridView
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.all(10),
            itemCount: categoryProducts != null
                ? categoryProducts!.data!.categoryList!.length
                : 2,

            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.9,
            ),
            itemBuilder: (context, index) {
              return Stack(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 241, 239, 239),

                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 136, 134, 129),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    height: 130,
                    width: double.infinity,
                  ),
                  Positioned(bottom: 5, left: 10, child: Text("")),
                  Positioned(
                    bottom: 20,
                    left: 10,
                    child: Text("leorum ipsm is a plat"),
                  ),
                ],
              );
            },
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        unselectedItemColor: Colors.white,
        backgroundColor: const Color(0xFF0A372F),

        currentIndex: selectedIndex,
        onTap: (value) {
          setState(() {
            selectedIndex = value;
          });
        },
        type: BottomNavigationBarType.fixed,

        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.stream), label: "Scheme"),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_outlined),
            label: "Recept",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.payment_rounded),
            label: "Products",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_2_outlined),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}

import 'dart:convert';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meatzo/core/di/injection_container.dart';
import 'package:meatzo/core/widgets/app_dialogs.dart';

import 'package:meatzo/features/home/presentation/bloc/get_home_data_cubit.dart';
import 'package:meatzo/features/home/presentation/bloc/get_home_data_state.dart';
import 'package:meatzo/screens/Mycart/Screens/Addtocartservice.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

// Ensure these imports are correct and available in your project
// import 'package:connectivity_plus/connectivity_plus.dart'; // If you're using this

import 'package:meatzo/presentation/Global_widget/Appcolor.dart';
import 'package:meatzo/presentation/Global_widget/apptext.dart';
import 'package:meatzo/presentation/Global_widget/gap.dart';

import 'package:meatzo/features/home/presentation/HomeScrens/pincodepopup.dart';
import 'package:meatzo/features/home/presentation/HomeScrens/pin_Code_service.dart';
import 'package:meatzo/screens/shop/allshopsgridpage.dart'; // Ensure this file exists
import 'package:meatzo/features/home/presentation/HomeScrens/near_shops.dart';
import 'package:meatzo/features/home/presentation/HomeScrens/shopsListHorizontal.dart';
import 'package:meatzo/screens/Mycart/Screens/mycartapiservice.dart';

class HomePageScreen extends StatefulWidget {
  const HomePageScreen({super.key});

  @override
  State<HomePageScreen> createState() => _HomePageScreenState();
}

class _HomePageScreenState extends State<HomePageScreen> {
  List<dynamic> BannerList = [];
  List<dynamic> categories = [];
  List<dynamic> shoplist = [];
  String? SelectedPincode;
  bool isLoding = true;
  int _currentBannerIndex = 0;

  String? _lastConfirmedPincode;

  @override
  void initState() {
    super.initState();
    // _initializeData();
  }

  Future<void> _initializeData() async {
    // await _checkAndShowPincode();

    final prefs = await SharedPreferences.getInstance();
    _lastConfirmedPincode = prefs.getString('selected_pincode');
  }

  Future<void> gethomepageData() async {
    if (!mounted) return;

    try {
      const baseurl = "http://10.0.2.2:8000/api/home";

      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString("auth_token");

      final response = await http.get(Uri.parse(baseurl), headers: {
        'Authorization': "Bearer $token",
        'Accept': 'application/json',
      });

      if (!mounted) return;

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final banners = data['banners'];
        final Categoriesdata = data["categories"]; // Correctly get categories
        final shoplistdata = data['shops']['data'];
        // Util.pretty(banners); // Assuming Util.pretty is for logging
        setState(() {
          BannerList = banners;
          categories = Categoriesdata; // Set the categories list
          shoplist = shoplistdata;
          isLoding = false;
        });
      } else {
        print("Failed to fetch home data. Status code: ${response.statusCode}");
        if (mounted) {
          setState(() {
            isLoding = false;
          });
        }
      }
    } catch (e) {
      print("Error fetching home data: $e");
      if (mounted) {
        setState(() {
          isLoding = false;
        });
      }
    }
  }

  Widget _buildBannerCarousel(List<dynamic> banners) {
    return Column(
      children: [
        const SizedBox(height: 16),
        CarouselSlider(
          options: CarouselOptions(
            height: 175.0,
            autoPlay: true,
            enlargeCenterPage: true,
            enlargeFactor: 0.18,
            viewportFraction: 0.9,
            autoPlayInterval: const Duration(seconds: 3),
            autoPlayAnimationDuration: const Duration(milliseconds: 800),
            onPageChanged: (index, reason) {
              setState(() {
                _currentBannerIndex = index;
              });
            },
          ),
          items: banners.map((banner) {
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 2.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.14),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CachedNetworkImage(
                      imageUrl: banner.image,
                      httpHeaders: const {'Connection': 'close'},
                      fit: BoxFit.cover,
                      width: double.infinity,
                      placeholder: (context, url) => Container(
                        color: Colors.grey.shade200,
                        child: const Center(
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        color: Colors.grey.shade200,
                        child: const Icon(Icons.broken_image,
                            color: Colors.grey, size: 36),
                      ),
                    ),
                    // Subtle Bottom Gradient for Title & CTA Readability
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.68),
                          ],
                          stops: const [0.45, 1.0],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 16,
                      right: 14,
                      bottom: 14,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              banner.name ?? "",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: Appcolor.primaryRed,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              "Order Now",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 10),
        // Animated Dots Indicator
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            banners.length,
            (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 3),
              height: 6,
              width: _currentBannerIndex == index ? 18 : 6,
              decoration: BoxDecoration(
                color: _currentBannerIndex == index
                    ? Appcolor.primaryRed
                    : Colors.grey.shade300,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _checkAndShowPincode() async {
    if (!mounted) return;

    try {
      final prefs = await SharedPreferences.getInstance();
      final savedPincode = prefs.getString('selected_pincode');

      if (savedPincode == null || savedPincode.isEmpty) {
        if (mounted) {
          _showPincodeBottomSheet(true);
        }
      } else {
        if (mounted) {
          setState(() {
            SelectedPincode = savedPincode;
          });
        }
      }
    } catch (e) {
      print("Error checking pincode: $e");
    }
  }

  void _showPincodeBottomSheet([bool isInitialLoad = false]) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return PincodeBottomSheet(
          context,
          onLocationSelected: (String newPincode) async {
            final prefs = await SharedPreferences.getInstance();
            final String? oldPincode = SelectedPincode;

            if (!isInitialLoad &&
                oldPincode != null &&
                oldPincode != newPincode) {
              await _promptAndClearCart(oldPincode, newPincode, prefs);
            }

            await prefs.setString('selected_pincode', newPincode);
            if (mounted) {
              setState(() {
                SelectedPincode = newPincode;
                _lastConfirmedPincode = newPincode;
                isLoding = false;
              });
              pincodeprovide(newPincode);
            }
          },
        );
      },
    );
  }

  Future<void> _promptAndClearCart(
      String oldPincode, String newPincode, SharedPreferences prefs) async {
    List<dynamic> currentCartItems = await CartApi.fetchCartData() ?? [];

    if (!mounted) return;

    if (currentCartItems.isNotEmpty) {
      bool? confirmClear = await showDialog<bool>(
        context: context,
        builder: (BuildContext dialogContext) {
          return AlertDialog(
            title: const Text('Pincode Changed'),
            content: Text(
                'Your delivery pincode has changed from $oldPincode to $newPincode. Your current cart items might not be deliverable to the new pincode. Do you want to clear your cart?'),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.of(dialogContext).pop(false);
                },
                child: const Text('No', style: TextStyle(color: Colors.grey)),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(dialogContext).pop(true);
                },
                child: const Text('Yes, Clear Cart',
                    style: TextStyle(color: Colors.red)),
              ),
            ],
          );
        },
      );

      if (!mounted) return;

      if (confirmClear == true) {
        await _clearCartOnPincodeChange(prefs);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Your cart has been cleared due to pincode change.'),
            duration: Duration(seconds: 4),
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
                'Cart not cleared. Some items may not be deliverable to the new pincode.'),
            duration: Duration(seconds: 5),
          ),
        );
      }
    }
  }

  Future<void> _clearCartOnPincodeChange(SharedPreferences prefs) async {
    final result = await CartService.clearFullCartHttp();
    if (!mounted) return;

    if (result['success']) {
      print("Cart cleared successfully from backend due to pincode change.");
    } else {
      print(
          "Failed to clear cart from backend during pincode change: ${result['message']}");
    }

    await prefs.remove('persisted_pincode_for_cart');
  }

  void pincodeprovide(String pincode) async {
    try {
      final service = PincodeService();
      final result = await service.updatePincode(pincode);
      if (result != null && mounted) {
        setState(() {
          SelectedPincode = pincode;
        });
        await gethomepageData(); // Re-fetch data after pincode change
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(" $result"),
            duration: const Duration(seconds: 2),
          ),
        );
      } else {
        print("Failed to update pincode");
      }
    } catch (e) {
      print("Error updating pincode: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<GetHomeDataCubit>()..gethomedetails(),
      child: Scaffold(
          body: BlocConsumer<GetHomeDataCubit, GetHomeDataState>(
              listener: (context, state) {
        if (state is HomeresponseLoadingFailuer) {
          AppDialogs.showErrorDilog(context,
              title: state.statusCode.toString(), message: state.error);
        }
      }, builder: (context, state) {
        if (state is HomeresponseLoading) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
        if (state is HomeresponseLoadingSucess) {
          final homedata = state.homeEntity;
          final banners = homedata.banners;
          final categoriesList = homedata.categories;
          final shopList = homedata.shops;
          print(shopList);

          return RefreshIndicator(
            onRefresh: () {
              return context.read<GetHomeDataCubit>().gethomedetails();
            },
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: _buildTopHeader(context),
                ),
                if (banners.isNotEmpty)
                  SliverToBoxAdapter(
                    child: _buildBannerCarousel(banners),
                  ),
                if (categoriesList.isNotEmpty)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              "WHAT'S ON YOUR MIND?",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.8,
                                color: Color(0xFF212121),
                              ),
                            ),
                          ),
                          Categories(categories: categoriesList),
                        ],
                      ),
                    ),
                  ),
                // const SliverToBoxAdapter(child: Gaph(height: 12)),
                if (shopList.isNotEmpty)
                  SliverToBoxAdapter(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 10),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: const Image(
                                  image: AssetImage(
                                      "lib/innitiel_screens/images/Murga.png"),
                                  height: 44,
                                  width: 44,
                                  fit: BoxFit.cover,
                                ),
                              ),
                              const SizedBox(width: 12),
                              const Expanded(
                                child: Text(
                                  "Fresh & Hygienic Meat From Your Favourite Shops",
                                  style: TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF212121),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => AllShopsGridPage(
                                        shops: shopList,
                                      ),
                                    ),
                                  );
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: Appcolor.primaryRed.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    "See all",
                                    style: TextStyle(
                                      color: Appcolor.primaryRed,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 13,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        ShopsNearyou(shops: shopList),
                      ],
                    ),
                  ),
                const SliverToBoxAdapter(child: Gaph(height: 12)),
              ],
              physics: const AlwaysScrollableScrollPhysics(),
            ),
          );
        }
        return Container();
      })),
    );
  }

  Widget _buildTopHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 12,
        left: 16,
        right: 16,
        bottom: 20,
      ),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Appcolor.primaryRed,
            const Color(0xFFB71C1C),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.vertical(
          bottom: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Appcolor.primaryRed.withOpacity(0.25),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Meatzo",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    "Fresh meat delivered fast",
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              Material(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                elevation: 2,
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => _showPincodeBottomSheet(false),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.location_on,
                            color: Appcolor.primaryRed, size: 16),
                        const SizedBox(width: 4),
                        Text(
                          SelectedPincode ?? "Select Pincode",
                          style: TextStyle(
                            color: Appcolor.primaryRed,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(width: 2),
                        Icon(Icons.keyboard_arrow_down_rounded,
                            color: Appcolor.primaryRed, size: 18),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Rounded Search Bar
          Container(
            height: 46,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: TextField(
              readOnly: true,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AllShopsGridPage(shops: []),
                  ),
                );
              },
              decoration: InputDecoration(
                hintText: "Search chicken, mutton, eggs...",
                hintStyle: TextStyle(
                  color: Colors.grey.shade500,
                  fontSize: 13.5,
                ),
                prefixIcon: Icon(
                  Icons.search_rounded,
                  color: Appcolor.primaryRed,
                  size: 22,
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

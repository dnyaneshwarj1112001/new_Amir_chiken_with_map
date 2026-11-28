// import 'package:cached_network_image/cached_network_image.dart';
// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// import 'package:meatzo/core/di/injection_container.dart';
// import 'package:meatzo/core/widgets/app_dialogs.dart';
// import 'package:meatzo/features/home/presentation/HomeScrens/near_shops.dart';
// import 'package:meatzo/features/home/presentation/HomeScrens/pin_Code_service.dart';
// import 'package:meatzo/features/home/presentation/HomeScrens/pincodepopup.dart';
// import 'package:meatzo/features/home/presentation/HomeScrens/shopsListHorizontal.dart';
// import 'package:meatzo/features/home/presentation/bloc/get_home_data_cubit.dart';
// import 'package:meatzo/features/home/presentation/bloc/get_home_data_state.dart';
// import 'package:meatzo/presentation/Global_widget/Appcolor.dart';
// import 'package:meatzo/presentation/Global_widget/gap.dart';
// import 'package:meatzo/screens/Mycart/Screens/Addtocartservice.dart';
// import 'package:meatzo/screens/Mycart/Screens/mycartapiservice.dart';
// import 'package:meatzo/screens/shop/allshopsgridpage.dart';

// class HomePageScreen extends StatefulWidget {
//   const HomePageScreen({super.key});

//   @override
//   State<HomePageScreen> createState() => _HomePageScreenState();
// }

// class _HomePageScreenState extends State<HomePageScreen> {
//   String? SelectedPincode;
//   String? _lastConfirmedPincode;
//   int _currentBannerIndex = 0;

//   @override
//   void initState() {
//     super.initState();
//     _loadSavedPincode();
//   }

//   Future<void> _loadSavedPincode() async {
//     final prefs = await SharedPreferences.getInstance();
//     final saved = prefs.getString('selected_pincode');
//     if (mounted && saved != null && saved.isNotEmpty) {
//       setState(() {
//         SelectedPincode = saved;
//         _lastConfirmedPincode = saved;
//       });
//     }
//   }

//   void _showPincodeBottomSheet([bool isInitialLoad = false]) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       shape: const RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//       ),
//       builder: (BuildContext bottomSheetContext) {
//         return PincodeBottomSheet(
//           bottomSheetContext,
//           onLocationSelected: (String newPincode) async {
//             final prefs = await SharedPreferences.getInstance();
//             final String? oldPincode = SelectedPincode;

//             if (!isInitialLoad &&
//                 oldPincode != null &&
//                 oldPincode != newPincode) {
//               await _promptAndClearCart(oldPincode, newPincode, prefs);
//             }

//             await prefs.setString('selected_pincode', newPincode);
//             if (mounted) {
//               setState(() {
//                 SelectedPincode = newPincode;
//                 _lastConfirmedPincode = newPincode;
//               });
//               pincodeprovide(newPincode);
//             }
//           },
//         );
//       },
//     );
//   }

//   Future<void> _promptAndClearCart(
//       String oldPincode, String newPincode, SharedPreferences prefs) async {
//     List<dynamic> currentCartItems = await CartApi.fetchCartData() ?? [];
//     if (!mounted) return;

//     if (currentCartItems.isNotEmpty) {
//       bool? confirmClear = await showDialog<bool>(
//         context: context,
//         builder: (BuildContext dialogContext) {
//           return AlertDialog(
//             shape:
//                 RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//             title: const Text('Pincode Changed'),
//             content: Text(
//                 'Your delivery pincode has changed from $oldPincode to $newPincode. Your current cart items might not be deliverable to the new pincode. Do you want to clear your cart?'),
//             actions: <Widget>[
//               TextButton(
//                 onPressed: () => Navigator.of(dialogContext).pop(false),
//                 child: const Text('No', style: TextStyle(color: Colors.grey)),
//               ),
//               TextButton(
//                 onPressed: () => Navigator.of(dialogContext).pop(true),
//                 child: const Text('Yes, Clear Cart',
//                     style: TextStyle(color: Colors.red)),
//               ),
//             ],
//           );
//         },
//       );

//       if (!mounted) return;

//       if (confirmClear == true) {
//         await _clearCartOnPincodeChange(prefs);
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text('Your cart has been cleared due to pincode change.'),
//             duration: Duration(seconds: 4),
//           ),
//         );
//       } else {
//         ScaffoldMessenger.of(context).showSnackBar(
//           const SnackBar(
//             content: Text(
//                 'Cart not cleared. Some items may not be deliverable to the new pincode.'),
//             duration: Duration(seconds: 5),
//           ),
//         );
//       }
//     }
//   }

//   Future<void> _clearCartOnPincodeChange(SharedPreferences prefs) async {
//     final result = await CartService.clearFullCartHttp();
//     if (!mounted) return;

//     if (result['success']) {
//       debugPrint("Cart cleared successfully due to pincode change.");
//     } else {
//       debugPrint("Failed to clear cart: ${result['message']}");
//     }
//     await prefs.remove('persisted_pincode_for_cart');
//   }

//   void pincodeprovide(String pincode, [BuildContext? cubitContext]) async {
//     try {
//       final service = PincodeService();
//       final result = await service.updatePincode(pincode);
//       if (result != null && mounted) {
//         setState(() {
//           SelectedPincode = pincode;
//         });
//         if (cubitContext != null && cubitContext.mounted) {
//           cubitContext.read<GetHomeDataCubit>().gethomedetails();
//         }
//         ScaffoldMessenger.of(context).showSnackBar(
//           SnackBar(
//             content: Text(" $result"),
//             duration: const Duration(seconds: 2),
//           ),
//         );
//       }
//     } catch (e) {
//       debugPrint("Error updating pincode: $e");
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => sl<GetHomeDataCubit>()..gethomedetails(),
//       child: Scaffold(
//         backgroundColor: const Color(0xFFF8F9FA),
//         body: BlocConsumer<GetHomeDataCubit, GetHomeDataState>(
//           listener: (context, state) {
//             if (state is HomeresponseLoadingFailuer) {
//               AppDialogs.showErrorDilog(
//                 context,
//                 title: state.statusCode.toString(),
//                 message: state.error,
//               );
//             }
//           },
//           builder: (context, state) {
//             if (state is HomeresponseLoading) {
//               return Center(
//                 child: CircularProgressIndicator(color: Appcolor.primaryRed),
//               );
//             }

//             if (state is HomeresponseLoadingSucess) {
//               final homedata = state.homeEntity;
//               final banners = homedata.banners;
//               final categoriesList = homedata.categories;
//               final shopList = homedata.shops;

//               return RefreshIndicator(
//                 color: Appcolor.primaryRed,
//                 onRefresh: () =>
//                     context.read<GetHomeDataCubit>().gethomedetails(),
//                 child: CustomScrollView(
//                   physics: const AlwaysScrollableScrollPhysics(),
//                   slivers: [
//                     // 1. Curved Gradient Header + Pincode Pill + Search Bar
//                     SliverToBoxAdapter(
//                       child: _buildTopHeader(context),
//                     ),

//                     // 2. Modern Banner Carousel + Overlay + Page Dots
//                     if (banners.isNotEmpty)
//                       SliverToBoxAdapter(
//                         child: _buildBannerCarousel(banners),
//                       ),

//                     // 3. "WHAT'S ON YOUR MIND?" + Existing Categories Widget
//                     if (categoriesList.isNotEmpty)
//                       SliverToBoxAdapter(
//                         child: Padding(
//                           padding: const EdgeInsets.only(top: 22),
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               const Padding(
//                                 padding: EdgeInsets.symmetric(horizontal: 16),
//                                 child: Text(
//                                   "WHAT'S ON YOUR MIND?",
//                                   style: TextStyle(
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.w800,
//                                     letterSpacing: 0.8,
//                                     color: Color(0xFF212121),
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(height: 12),
//                               Categories(categories: categoriesList),
//                             ],
//                           ),
//                         ),
//                       ),

//                     const SliverToBoxAdapter(child: Gaph(height: 12)),

//                     // 4. Nearby Shops Header + Existing ShopsNearyou Widget
//                     if (shopList.isNotEmpty)
//                       SliverToBoxAdapter(
//                         child: Column(
//                           children: [
//                             Padding(
//                               padding: const EdgeInsets.symmetric(
//                                   horizontal: 16, vertical: 10),
//                               child: Row(
//                                 children: [
//                                   ClipRRect(
//                                     borderRadius: BorderRadius.circular(10),
//                                     child: const Image(
//                                       image: AssetImage(
//                                           "lib/innitiel_screens/images/Murga.png"),
//                                       height: 44,
//                                       width: 44,
//                                       fit: BoxFit.cover,
//                                     ),
//                                   ),
//                                   const SizedBox(width: 12),
//                                   const Expanded(
//                                     child: Text(
//                                       "Fresh & Hygienic Meat From Your Favourite Shops",
//                                       style: TextStyle(
//                                         fontSize: 15,
//                                         fontWeight: FontWeight.bold,
//                                         color: Color(0xFF212121),
//                                       ),
//                                     ),
//                                   ),
//                                   const SizedBox(width: 8),
//                                   InkWell(
//                                     onTap: () {
//                                       Navigator.push(
//                                         context,
//                                         MaterialPageRoute(
//                                           builder: (context) =>
//                                               AllShopsGridPage(
//                                             shops: shopList,
//                                           ),
//                                         ),
//                                       );
//                                     },
//                                     child: Container(
//                                       padding: const EdgeInsets.symmetric(
//                                           horizontal: 10, vertical: 5),
//                                       decoration: BoxDecoration(
//                                         color: Appcolor.primaryRed
//                                             .withOpacity(0.1),
//                                         borderRadius: BorderRadius.circular(12),
//                                       ),
//                                       child: Text(
//                                         "See all",
//                                         style: TextStyle(
//                                           color: Appcolor.primaryRed,
//                                           fontWeight: FontWeight.w700,
//                                           fontSize: 13,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             ShopsNearyou(shops: shopList),
//                           ],
//                         ),
//                       ),

//                     const SliverToBoxAdapter(child: SizedBox(height: 24)),
//                   ],
//                 ),
//               );
//             }

//             return const Center(
//               child: Text("Hello Dnyaneshwar"),
//             );
//           },
//         ),
//       ),
//     );
//   }

//   // ==================== MODERN CURVED HEADER ====================
  

//   // ==================== MODERN BANNER CAROUSEL ====================
//   Widget _buildBannerCarousel(List<dynamic> banners) {
//     return Column(
//       children: [
//         const SizedBox(height: 16),
//         CarouselSlider(
//           options: CarouselOptions(
//             height: 175.0,
//             autoPlay: true,
//             enlargeCenterPage: true,
//             enlargeFactor: 0.18,
//             viewportFraction: 0.9,
//             autoPlayInterval: const Duration(seconds: 3),
//             autoPlayAnimationDuration: const Duration(milliseconds: 800),
//             onPageChanged: (index, reason) {
//               setState(() {
//                 _currentBannerIndex = index;
//               });
//             },
//           ),
//           items: banners.map((banner) {
//             return Container(
//               margin: const EdgeInsets.symmetric(horizontal: 2.0),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(18),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.14),
//                     blurRadius: 8,
//                     offset: const Offset(0, 4),
//                   ),
//                 ],
//               ),
//               child: ClipRRect(
//                 borderRadius: BorderRadius.circular(18),
//                 child: Stack(
//                   fit: StackFit.expand,
//                   children: [
//                     CachedNetworkImage(
//                       imageUrl: banner.image,
//                       httpHeaders: const {'Connection': 'close'},
//                       fit: BoxFit.cover,
//                       width: double.infinity,
//                       placeholder: (context, url) => Container(
//                         color: Colors.grey.shade200,
//                         child: const Center(
//                           child: CircularProgressIndicator(strokeWidth: 2),
//                         ),
//                       ),
//                       errorWidget: (context, url, error) => Container(
//                         color: Colors.grey.shade200,
//                         child: const Icon(Icons.broken_image,
//                             color: Colors.grey, size: 36),
//                       ),
//                     ),
//                     // Subtle Bottom Gradient for Title & CTA Readability
//                     Container(
//                       decoration: BoxDecoration(
//                         gradient: LinearGradient(
//                           begin: Alignment.topCenter,
//                           end: Alignment.bottomCenter,
//                           colors: [
//                             Colors.transparent,
//                             Colors.black.withOpacity(0.68),
//                           ],
//                           stops: const [0.45, 1.0],
//                         ),
//                       ),
//                     ),
//                     Positioned(
//                       left: 16,
//                       right: 14,
//                       bottom: 14,
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Expanded(
//                             child: Text(
//                               banner.title ?? "",
//                               maxLines: 1,
//                               overflow: TextOverflow.ellipsis,
//                               style: const TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 16,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                           const SizedBox(width: 8),
//                           Container(
//                             padding: const EdgeInsets.symmetric(
//                                 horizontal: 12, vertical: 6),
//                             decoration: BoxDecoration(
//                               color: Appcolor.primaryRed,
//                               borderRadius: BorderRadius.circular(20),
//                             ),
//                             child: const Text(
//                               "Order Now",
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 11.5,
//                                 fontWeight: FontWeight.w700,
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           }).toList(),
//         ),
//         const SizedBox(height: 10),
//         // Animated Dots Indicator
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: List.generate(
//             banners.length,
//             (index) => AnimatedContainer(
//               duration: const Duration(milliseconds: 250),
//               margin: const EdgeInsets.symmetric(horizontal: 3),
//               height: 6,
//               width: _currentBannerIndex == index ? 18 : 6,
//               decoration: BoxDecoration(
//                 color: _currentBannerIndex == index
//                     ? Appcolor.primaryRed
//                     : Colors.grey.shade300,
//                 borderRadius: BorderRadius.circular(6),
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
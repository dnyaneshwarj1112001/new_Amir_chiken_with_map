import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:meatzo/features/home/domain/entities/homeEntities.dart';
import 'package:meatzo/presentation/Global_widget/AppbarGlobal.dart';
import 'package:meatzo/presentation/Global_widget/Appcolor.dart';
import 'package:meatzo/presentation/Global_widget/apptext.dart';
import 'package:meatzo/presentation/Global_widget/emtydata.dart';
import 'package:meatzo/screens/shop/ShopDetailsPage.dart';

class AllShopsGridPage extends StatefulWidget {
  final List<dynamic> shops;

  const AllShopsGridPage({
    super.key,
    required this.shops,
  });

  @override
  State<AllShopsGridPage> createState() => _AllShopsGridPageState();
}

class _AllShopsGridPageState extends State<AllShopsGridPage> {
  // Helper to safely extract fields whether `shop` is a ShopEntity or a Map
  Map<String, String> _extractShopData(dynamic shop) {
    if (shop is ShopEntity) {
      return {
        'id': shop.id.toString(),
        'name': shop.name,
        'image': shop.image,
        'opens_at': shop.opensAt ?? 'N/A',
        'closes_at': shop.closesAt ?? 'N/A',
        'pincode': shop.pincode?.toString() ?? 'N/A',
        'delivery_time': '30-40 Mins',
        'lat': '',
        'lng': '',
      };
    } else if (shop is Map<String, dynamic>) {
      return {
        'id': shop['id']?.toString() ?? '',
        'name': shop['name']?.toString() ?? 'Unknown',
        'image': shop['image']?.toString() ?? '',
        'opens_at': shop['opens_at']?.toString() ?? 'N/A',
        'closes_at': shop['closes_at']?.toString() ?? 'N/A',
        'pincode': shop['pincode']?.toString() ?? 'N/A',
        'delivery_time': shop['delivery_time']?.toString() ?? '30-40 Mins',
        'lat': shop['lat']?.toString() ?? '',
        'lng': shop['lng']?.toString() ?? '',
      };
    }
    return {
      'id': '',
      'name': 'Unknown',
      'image': '',
      'opens_at': 'N/A',
      'closes_at': 'N/A',
      'pincode': 'N/A',
      'delivery_time': '30-40 Mins',
      'lat': '',
      'lng': '',
    };
  }

  void navigateToDetails(Map<String, String> shopData) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ShopDetailsPage(
          text: shopData['name'] ?? 'Unknown',
          shopId: shopData['id'] ?? '',
          images: shopData['image'] ?? '',
          deliveryIn: shopData['delivery_time'] ?? '30-40 Mins',
          closedAt: shopData['closes_at'] ?? 'N/A',
          openAt: shopData['opens_at'] ?? 'N/A',
          latitude: shopData['lat'] ?? '',
          lagitude: shopData['lng'] ?? '',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.shops.isEmpty) {
      return Scaffold(
        appBar: CustomAppBar(title: 'All Shops'),
        body: const EmptyStateWidget(
          message: "No shops available.",
          icon: Icons.store_mall_directory,
          height: 240,
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: CustomAppBar(title: 'All Shops'),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: GridView.builder(
          physics: const BouncingScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.72,
          ),
          itemCount: widget.shops.length,
          itemBuilder: (context, index) {
            final shopData = _extractShopData(widget.shops[index]);
            final shopId = shopData['id']!;
            final shopName = shopData['name']!;
            final shopImage = shopData['image']!;
            final opensAt = shopData['opens_at']!;
            final pincode = shopData['pincode']!;
            final deliveryTime = shopData['delivery_time']!;

            if (shopId.isEmpty || shopName == 'Unknown') {
              return const SizedBox.shrink();
            }

            return Card(
              elevation: 4,
              shadowColor: Colors.black26,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => navigateToDetails(shopData),
                splashColor: Appcolor.primaryRed.withOpacity(0.2),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      flex: 5,
                      child: shopImage.isNotEmpty
                          ? CachedNetworkImage(
                              imageUrl: shopImage,
                              httpHeaders: const {'Connection': 'close'},
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Container(
                                color: Colors.grey[200],
                                child: const Center(
                                  child:
                                      CircularProgressIndicator(strokeWidth: 2),
                                ),
                              ),
                              errorWidget: (context, url, error) => Container(
                                color: Colors.grey[300],
                                child: const Icon(
                                  Icons.storefront,
                                  color: Colors.red,
                                  size: 40,
                                ),
                              ),
                            )
                          : Container(
                              color: Colors.grey[300],
                              child: const Icon(
                                Icons.storefront,
                                color: Colors.red,
                                size: 40,
                              ),
                            ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8.0, vertical: 6.0),
                      child: Column(
                        children: [
                          Apptext(
                            text: shopName,
                            fontWeight: FontWeight.bold,
                            size: 14,
                          ),
                          const SizedBox(height: 3),
                          Text(
                            "Opens: $opensAt",
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: Colors.grey,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.location_on,
                                  size: 13, color: Colors.red),
                              const SizedBox(width: 2),
                              Text(
                                pincode,
                                style: const TextStyle(
                                  color: Colors.grey,
                                  fontSize: 11.5,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 2),
                          Text(
                            "Delivery: $deliveryTime",
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: Colors.green,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: 38,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Appcolor.primaryRed,
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Shop Now",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13.5,
                            ),
                          ),
                          SizedBox(width: 6),
                          Icon(Icons.shopping_cart,
                              color: Colors.white, size: 18),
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
    );
  }
}

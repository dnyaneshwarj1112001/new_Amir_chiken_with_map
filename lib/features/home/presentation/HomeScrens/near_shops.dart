import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:meatzo/features/home/domain/entities/homeEntities.dart';
import 'package:meatzo/presentation/Global_widget/Appcolor.dart';
import 'package:meatzo/presentation/Global_widget/apptext.dart';
import 'package:meatzo/presentation/Global_widget/emtydata.dart';
import 'package:meatzo/screens/shop/ShopDetailsPage.dart';

class ShopsNearyou extends StatefulWidget {
  final List<dynamic> shops;
  final String time;
  final int pincode;

  const ShopsNearyou({
    super.key,
    required this.shops,
    this.time = "30-40 Mins",
    this.pincode = 415524,
  });

  @override
  State<ShopsNearyou> createState() => _ShopsNearyouState();
}

class _ShopsNearyouState extends State<ShopsNearyou> {
  // Safely extracts shop fields whether the item is a ShopEntity or a Map
  Map<String, String> _extractShopData(dynamic shop) {
    if (shop is ShopEntity) {
      return {
        'id': shop.id.toString(),
        'name': shop.name,
        'image': shop.image,
        'opens_at': '09:00 AM',
        'closes_at': '10:00 PM',
        'pincode': widget.pincode.toString(),
        'lat': '',
        'lng': '',
      };
    }
    return {
      'id': '',
      'name': 'Unknown',
      'image': '',
      'opens_at': 'N/A',
      'closes_at': 'N/A',
      'pincode': widget.pincode.toString(),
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
          deliveryIn: shopData['opens_at'] ?? 'N/A',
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
      return const EmptyStateWidget(
        message: "No shops found near you",
        icon: Icons.store_mall_directory,
        height: 240,
      );
    }

    return SizedBox(
      height: 245,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemExtent: 168,
        itemCount: widget.shops.length,
        itemBuilder: (context, index) {
          final shopData = _extractShopData(widget.shops[index]);
          final shopId = shopData['id']!;
          final shopName = shopData['name']!;
          final shopImage = shopData['image']!;
          final opensAt = shopData['opens_at']!;
          final pincode = shopData['pincode']!;

          if (shopId.isEmpty || shopName == 'Unknown') {
            return const SizedBox.shrink();
          }

          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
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
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: InkWell(
                onTap: () => navigateToDetails(shopData),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    AspectRatio(
                      aspectRatio: 1.5,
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
                                color: Colors.grey[200],
                                child: const Icon(
                                  Icons.storefront,
                                  color: Colors.red,
                                  size: 36,
                                ),
                              ),
                            )
                          : Container(
                              color: Colors.grey[200],
                              child: const Icon(
                                Icons.storefront,
                                color: Colors.grey,
                                size: 36,
                              ),
                            ),
                    ),
                    const SizedBox(height: 8),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Column(
                        children: [
                          Apptext(
                            text: shopName,
                            fontWeight: FontWeight.bold,
                            size: 13,
                          ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Apptext(
                                text: "Opens: ",
                                fontWeight: FontWeight.w600,
                                size: 11,
                              ),
                              Flexible(
                                child: Apptext(
                                  text: opensAt,
                                  size: 11,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.location_on,
                                  size: 13, color: Colors.red),
                              Text(
                                " $pincode",
                                style: TextStyle(
                                  color: Colors.grey[700],
                                  fontSize: 11.5,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Container(
                      height: 36,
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
                              fontSize: 13,
                            ),
                          ),
                          SizedBox(width: 6),
                          Icon(Icons.shopping_cart,
                              color: Colors.white, size: 16),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

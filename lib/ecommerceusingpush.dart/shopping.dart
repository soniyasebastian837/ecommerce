import 'package:ecommerce/ecommerceusingpush.dart/modalscreen.dart';
import 'package:flutter/material.dart';

class Shopping extends StatelessWidget {
  List<Shoppingmodel> dress = [
    Shoppingmodel(
      name: "Women Maxi red dress",
      brand: "tckty",
      image: "assets/red.jpg",
      rating: 4.1,
      reviews: "3K",
      discount: "87",
      price: "₹441",
      oldPrice: "₹3,599",
    ),
    Shoppingmodel(
      name: "Women Fit & Flare",
      brand: "Deklook",
      image: "assets/ofwhite.jpg",
      rating: 4.1,
      reviews: "1K",
      discount: "73",
      price: "₹403",
      oldPrice: "₹1,499",
    ),
    Shoppingmodel(
      name: "Women A-line Black Maxi Dress",
      brand: "BLUERTONE",
      image: "assets/bluertone.jpg",
      rating: 4,
      reviews: "3K",
      discount: "71",
      price: "₹451",
      oldPrice: "₹1,599",
    ),
    Shoppingmodel(
      name: "Women Fit and Flare Black Dress",
      brand: "Dekloo",
      image: "assets/black.jpg",
      rating: 4,
      reviews: "3K",
      discount: "68",
      price: "₹318",
      oldPrice: "₹999",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue.shade100,
        elevation: 0,
        leading: Icon(Icons.arrow_back),
        title: Container(
          height: 40,
          padding: EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
          ),
          child: Row(
            children: [
              Icon(Icons.search, color: Colors.black),
              SizedBox(width: 5),
              Text("dress for women"),
            ],
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Icon(Icons.shopping_cart),
          ),
        ],
      ),
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 0.62,
        ),
        itemBuilder: (context, index) {
          final shoppping = dress[index];
          return GestureDetector(
            onTap: () {
              Navigator.pushNamed(context, "detail", arguments: dress[index]);
            },
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.asset(
                          shoppping.image,
                          width: double.infinity,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Positioned(
                        top: 8,
                        left: 8,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          color: Colors.white,
                          child: Text("AD", style: TextStyle(fontSize: 10)),
                        ),
                      ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: CircleAvatar(
                          radius: 16,
                          backgroundColor: Colors.white,
                          child: Icon(Icons.favorite_border, size: 16),
                        ),
                      ),
                      Positioned(
                        bottom: 8,
                        left: 8,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Row(
                            children: [
                              Text("${shoppping.rating}"),
                              Icon(Icons.star, color: Colors.green, size: 14),
                              SizedBox(width: 3),
                              Text(shoppping.reviews),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 6),
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.purple.shade100,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text("trendy", style: TextStyle(fontSize: 10)),
                    ),
                    SizedBox(width: 6),
                    Text(
                      shoppping.brand,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                SizedBox(height: 4),
                Text(
                  shoppping.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      "${shoppping.discount}%",
                      style: TextStyle(color: Colors.green),
                    ),
                    SizedBox(width: 4),
                    Text(
                      shoppping.oldPrice,
                      style: TextStyle(
                        decoration: TextDecoration.lineThrough,
                        color: Colors.grey,
                      ),
                    ),
                    SizedBox(width: 4),
                    Text(
                      shoppping.price,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                SizedBox(height: 4),

                Text(
                  "WOW! ₹371 with UPI",
                  style: TextStyle(color: Colors.blue, fontSize: 12),
                ),

                SizedBox(height: 2),

                Text("Delivery by 23rd Apr", style: TextStyle(fontSize: 12)),
              ],
            ),
          );
        },
        itemCount: dress.length,
      ),
    );
  }
}

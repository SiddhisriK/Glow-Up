import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ProductsPage extends StatelessWidget {
  final List<Map<String, String>> products = [
    {
      'name': 'Moisturizer',
      'description': 'Hydrating and lightweight, perfect for daily use.',
      'amazon': 'https://www.amazon.in/s?k=moisturizer',
      'flipkart': 'https://www.flipkart.com/search?q=moisturizer',
      'nykaa': 'https://www.nykaa.com/search/result/?q=moisturizer',
    },
    {
      'name': 'Sunscreen',
      'description': 'SPF 50 with broad-spectrum protection against UVA and UVB rays.',
      'amazon': 'https://www.amazon.in/s?k=sunscreen',
      'flipkart': 'https://www.flipkart.com/search?q=sunscreen',
      'nykaa': 'https://www.nykaa.com/search/result/?q=sunscreen',
    },
    {
      'name': 'Anti-Aging Serum',
      'description': 'Reduces fine lines and wrinkles, enriched with antioxidants.',
      'amazon': 'https://www.amazon.in/s?k=anti-aging+serum',
      'flipkart': 'https://www.flipkart.com/search?q=anti-aging+serum',
      'nykaa': 'https://www.nykaa.com/search/result/?q=anti-aging+serum',
    },
    {
      'name': 'Vitamin C Serum',
      'description': 'Brightens the complexion and evens out skin tone.',
      'amazon': 'https://www.amazon.in/s?k=vitamin+c+serum',
      'flipkart': 'https://www.flipkart.com/search?q=vitamin+c+serum',
      'nykaa': 'https://www.nykaa.com/search/result/?q=vitamin+c+serum',
    },
    {
      'name': 'Hydrating Face Mask',
      'description': 'Deeply nourishes and hydrates dry skin.',
      'amazon': 'https://www.amazon.in/s?k=hydrating+face+mask',
      'flipkart': 'https://www.flipkart.com/search?q=hydrating+face+mask',
      'nykaa': 'https://www.nykaa.com/search/result/?q=hydrating+face+mask',
    },
    {
      'name': 'Exfoliating Scrub',
      'description': 'Gently removes dead skin cells for a smoother texture.',
      'amazon': 'https://www.amazon.in/s?k=exfoliating+scrub',
      'flipkart': 'https://www.flipkart.com/search?q=exfoliating+scrub',
      'nykaa': 'https://www.nykaa.com/search/result/?q=exfoliating+scrub',
    },
    {
      'name': 'Eye Cream',
      'description': 'Reduces dark circles and puffiness around the eyes.',
      'amazon': 'https://www.amazon.in/s?k=eye+cream',
      'flipkart': 'https://www.flipkart.com/search?q=eye+cream',
      'nykaa': 'https://www.nykaa.com/search/result/?q=eye+cream',
    },
    {
      'name': 'Lip Balm',
      'description': 'Moisturizes and protects lips from dryness.',
      'amazon': 'https://www.amazon.in/s?k=lip+balm',
      'flipkart': 'https://www.flipkart.com/search?q=lip+balm',
      'nykaa': 'https://www.nykaa.com/search/result/?q=lip+balm',
    },
    {
      'name': 'Night Cream',
      'description': 'Rejuvenates skin overnight with a rich blend of nutrients.',
      'amazon': 'https://www.amazon.in/s?k=night+cream',
      'flipkart': 'https://www.flipkart.com/search?q=night+cream',
      'nykaa': 'https://www.nykaa.com/search/result/?q=night+cream',
    },
    {
      'name': 'Cleanser',
      'description': 'Removes impurities and makeup, leaving skin fresh and clean.',
      'amazon': 'https://www.amazon.in/s?k=cleanser',
      'flipkart': 'https://www.flipkart.com/search?q=cleanser',
      'nykaa': 'https://www.nykaa.com/search/result/?q=cleanser',
    },
    {
      'name': 'Face Oil',
      'description': 'Nourishes the skin and adds a natural glow.',
      'amazon': 'https://www.amazon.in/s?k=face+oil',
      'flipkart': 'https://www.flipkart.com/search?q=face+oil',
      'nykaa': 'https://www.nykaa.com/search/result/?q=face+oil',
    },
    {
      'name': 'Toner',
      'description': 'Balances skin’s pH and tightens pores.',
      'amazon': 'https://www.amazon.in/s?k=toner',
      'flipkart': 'https://www.flipkart.com/search?q=toner',
      'nykaa': 'https://www.nykaa.com/search/result/?q=toner',
    },
    {
      'name': 'BB Cream',
      'description': 'Light coverage with added skincare benefits.',
      'amazon': 'https://www.amazon.in/s?k=bb+cream',
      'flipkart': 'https://www.flipkart.com/search?q=bb+cream',
      'nykaa': 'https://www.nykaa.com/search/result/?q=bb+cream',
    },
    {
      'name': 'Body Lotion',
      'description': 'Moisturizes and softens dry skin.',
      'amazon': 'https://www.amazon.in/s?k=body+lotion',
      'flipkart': 'https://www.flipkart.com/search?q=body+lotion',
      'nykaa': 'https://www.nykaa.com/search/result/?q=body+lotion',
    },
    {
      'name': 'Hair Serum',
      'description': 'Adds shine and smoothness to hair.',
      'amazon': 'https://www.amazon.in/s?k=hair+serum',
      'flipkart': 'https://www.flipkart.com/search?q=hair+serum',
      'nykaa': 'https://www.nykaa.com/search/result/?q=hair+serum',
    },
    {
      'name': 'Shampoo',
      'description': 'Cleanses hair without stripping moisture.',
      'amazon': 'https://www.amazon.in/s?k=shampoo',
      'flipkart': 'https://www.flipkart.com/search?q=shampoo',
      'nykaa': 'https://www.nykaa.com/search/result/?q=shampoo',
    },
    {
      'name': 'Conditioner',
      'description': 'Detangles hair and adds moisture.',
      'amazon': 'https://www.amazon.in/s?k=conditioner',
      'flipkart': 'https://www.flipkart.com/search?q=conditioner',
      'nykaa': 'https://www.nykaa.com/search/result/?q=conditioner',
    },
    {
      'name': 'Face Wash',
      'description': 'Gently cleanses the skin, removing dirt and oil.',
      'amazon': 'https://www.amazon.in/s?k=face+wash',
      'flipkart': 'https://www.flipkart.com/search?q=face+wash',
      'nykaa': 'https://www.nykaa.com/search/result/?q=face+wash',
    },
    {
      'name': 'Hand Cream',
      'description': 'Moisturizes and softens dry hands.',
      'amazon': 'https://www.amazon.in/s?k=hand+cream',
      'flipkart': 'https://www.flipkart.com/search?q=hand+cream',
      'nykaa': 'https://www.nykaa.com/search/result/?q=hand+cream',
    },
    {
      'name': 'Body Wash',
      'description': 'Cleanses and refreshes the skin.',
      'amazon': 'https://www.amazon.in/s?k=body+wash',
      'flipkart': 'https://www.flipkart.com/search?q=body+wash',
      'nykaa': 'https://www.nykaa.com/search/result/?q=body+wash',
    },
  ];

  Future<void> _launchURL(String url) async {
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  void _showPurchaseOptions(BuildContext context, String productName, String amazonUrl, String flipkartUrl, String nykaaUrl) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Purchase $productName'),
          content: Text('Choose a platform to buy $productName:'),
          actions: [
            TextButton(
              onPressed: () {
                _launchURL(amazonUrl);
                Navigator.of(context).pop();
              },
              child: Text('Amazon'),
            ),
            TextButton(
              onPressed: () {
                _launchURL(flipkartUrl);
                Navigator.of(context).pop();
              },
              child: Text('Flipkart'),
            ),
            TextButton(
              onPressed: () {
                _launchURL(nykaaUrl);
                Navigator.of(context).pop();
              },
              child: Text('Nykaa'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Recommended Products'),
        backgroundColor: Colors.pink, // Match the app bar color
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16.0),
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Align(
              alignment: Alignment.centerLeft,
              child: AnimatedContainer(
                duration: Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                decoration: BoxDecoration(
                  color: Colors.pink[50], // Baby pink background
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.pink.withOpacity(0.3),
                      spreadRadius: 3,
                      blurRadius: 5,
                      offset: Offset(0, 3),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink[200], // Baby pink button color
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: EdgeInsets.all(16.0),
                  ),
                  onPressed: () => _showPurchaseOptions(
                    context,
                    product['name']!,
                    product['amazon']!,
                    product['flipkart']!,
                    product['nykaa']!,
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.shopping_cart, color: Colors.white),
                      SizedBox(width: 8.0),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product['name']!,
                              style: TextStyle(
                                fontSize: 18.0,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 8.0),
                            Text(
                              product['description']!,
                              style: TextStyle(fontSize: 16.0, color: Colors.white70),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

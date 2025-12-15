import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:tech_store/colors.dart';
import 'package:tech_store/model.dart';
import 'package:tech_store/product_item.dart';
import 'utils/responsive.dart';
import 'screens/product_details.dart';
import 'screens/cart_screen.dart';
import 'screens/search_screen.dart';
import 'screens/all_products_screen.dart';
import 'providers/cart_provider.dart';
import 'widgets/enhanced_image.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<String> items = [
    "assets/banners_electronics/banner_1.png",
    "assets/banners_electronics/banner_2.png",
    "assets/banners_electronics/banner_3.png",
  ];

  List<CategoryModel> category = [
    CategoryModel(
      name: 'Smartphones',
      image: "assets/categories_electronics/smartphones.png",
    ),
    CategoryModel(
      name: 'Laptops',
      image: "assets/categories_electronics/laptops.png",
    ),
    CategoryModel(
      name: 'Tablets',
      image: "assets/categories_electronics/tablets.png",
    ),
    CategoryModel(
      name: 'Accessories',
      image: "assets/categories_electronics/accessories.png",
    ),
    CategoryModel(
      name: 'TVs & Audio',
      image: "assets/categories_electronics/tvs.png",
    ),
  ];

  List<ProductModel> product = [
    ProductModel(
      name: "iPhone 15 Pro",
      image: "assets/electronics/iphone_15_pro.png",
      price: "999.99",
      rate: "4.8",
      rateCount: "1543",
      description: "أحدث هاتف من Apple مع شريحة A17 Pro وكاميرا احترافية بدقة 48 ميجابكسل. تصميم من التيتانيوم مع شاشة Super Retina XDR.",
      category: "Smartphones",
      features: [
        "شريحة A17 Pro بتقنية 3 نانومتر",
        "كاميرا رئيسية 48MP مع تقريب بصري 5x",
        "شاشة ProMotion 120Hz",
        "تصميم من التيتانيوم خفيف الوزن",
        "منفذ USB-C مع Thunderbolt 3",
      ],
      specifications: {
        "الشاشة": "6.1 بوصة OLED",
        "المعالج": "Apple A17 Pro",
        "الذاكرة": "8GB RAM",
        "التخزين": "256GB",
        "البطارية": "3274 mAh",
        "الكاميرا": "48MP + 12MP + 12MP",
      },
      colors: ["أسود تيتانيوم", "أبيض تيتانيوم", "أزرق تيتانيوم", "طبيعي تيتانيوم"],
    ),
    ProductModel(
      name: "Samsung Galaxy S24",
      image: "assets/electronics/samsung_galaxy_s24.png",
      price: "849.99",
      rate: "4.7",
      rateCount: "1289",
      description: "هاتف Samsung الرائد مع ذكاء اصطناعي متقدم وكاميرا بدقة 50 ميجابكسل. شاشة Dynamic AMOLED 2X مذهلة.",
      category: "Smartphones",
      features: [
        "معالج Snapdragon 8 Gen 3",
        "كاميرا 50MP مع تقنية AI",
        "شحن سريع 45W",
        "مقاومة للماء IP68",
        "Galaxy AI للترجمة الفورية",
      ],
      specifications: {
        "الشاشة": "6.2 بوصة AMOLED",
        "المعالج": "Snapdragon 8 Gen 3",
        "الذاكرة": "8GB RAM",
        "التخزين": "256GB",
        "البطارية": "4000 mAh",
        "الكاميرا": "50MP + 12MP + 10MP",
      },
      colors: ["أسود", "رمادي", "بنفسجي", "أصفر"],
    ),
    ProductModel(
      name: "MacBook Pro M3",
      image: "assets/electronics/macbook_pro_m3.png",
      price: "1999.99",
      rate: "4.9",
      rateCount: "2341",
      description: "لابتوب احترافي بشريحة M3 القوية. أداء استثنائي للمبدعين والمطورين مع شاشة Liquid Retina XDR.",
      category: "Laptops",
      features: [
        "شريحة Apple M3 بـ 8 أنوية",
        "شاشة 14.2 بوصة Liquid Retina XDR",
        "بطارية تدوم حتى 22 ساعة",
        "ذاكرة موحدة 16GB",
        "3 منافذ Thunderbolt 4",
      ],
      specifications: {
        "الشاشة": "14.2 بوصة 3024x1964",
        "المعالج": "Apple M3 8-Core",
        "الذاكرة": "16GB Unified",
        "التخزين": "512GB SSD",
        "البطارية": "70 Wh",
        "الوزن": "1.55 كجم",
      },
      colors: ["رمادي فلكي", "فضي"],
    ),
    ProductModel(
      name: "iPad Air",
      image: "assets/electronics/ipad_air.png",
      price: "599.99",
      rate: "4.6",
      rateCount: "987",
      description: "تابلت قوي ومتعدد الاستخدامات مع شريحة M1. مثالي للإبداع والإنتاجية مع دعم Apple Pencil.",
      category: "Tablets",
      features: [
        "شريحة Apple M1 القوية",
        "شاشة Liquid Retina 10.9 بوصة",
        "دعم Apple Pencil الجيل الثاني",
        "كاميرا أمامية 12MP بتقنية Center Stage",
        "منفذ USB-C بسرعة عالية",
      ],
      specifications: {
        "الشاشة": "10.9 بوصة LED",
        "المعالج": "Apple M1",
        "الذاكرة": "8GB RAM",
        "التخزين": "256GB",
        "البطارية": "حتى 10 ساعات",
        "الوزن": "461 جرام",
      },
      colors: ["رمادي فلكي", "أزرق", "وردي", "بنفسجي", "أبيض نجمي"],
    ),
    ProductModel(
      name: "Sony WH-1000XM5",
      image: "assets/electronics/sony_headphones.png",
      price: "399.99",
      rate: "4.8",
      rateCount: "1876",
      description: "سماعات لاسلكية رائدة في إلغاء الضوضاء. جودة صوت استثنائية مع راحة طوال اليوم.",
      category: "Accessories",
      features: [
        "إلغاء ضوضاء متقدم بـ 8 ميكروفونات",
        "جودة صوت Hi-Res Audio",
        "بطارية تدوم 30 ساعة",
        "شحن سريع - 3 دقائق = 3 ساعات",
        "اتصال متعدد الأجهزة",
      ],
      specifications: {
        "النوع": "Over-Ear لاسلكية",
        "البطارية": "30 ساعة",
        "الاتصال": "Bluetooth 5.2",
        "الوزن": "250 جرام",
        "الشحن": "USB-C",
        "المدى": "10 متر",
      },
      colors: ["أسود", "فضي"],
    ),
    ProductModel(
      name: "AirPods Pro 2",
      image: "assets/electronics/airpods_pro_2.png",
      price: "249.99",
      rate: "4.7",
      rateCount: "2154",
      description: "سماعات لاسلكية بإلغاء ضوضاء نشط. صوت غامر مع شريحة H2 الجديدة.",
      category: "Accessories",
      features: [
        "إلغاء ضوضاء نشط محسّن 2x",
        "صوت محيطي مخصص",
        "مقاومة للماء والعرق IPX4",
        "شحن لاسلكي MagSafe",
        "تحكم باللمس في الساق",
      ],
      specifications: {
        "الشريحة": "Apple H2",
        "البطارية": "6 ساعات (30 مع العلبة)",
        "الاتصال": "Bluetooth 5.3",
        "الوزن": "5.3 جرام للسماعة",
        "الشحن": "Lightning / MagSafe",
        "المقاومة": "IPX4",
      },
      colors: ["أبيض"],
    ),
    ProductModel(
      name: "Samsung 55\" 4K TV",
      image: "assets/electronics/samsung_tv.png",
      price: "799.99",
      rate: "4.6",
      rateCount: "876",
      description: "تلفزيون ذكي بدقة 4K مع تقنية QLED. ألوان نابضة بالحياة وتباين مذهل.",
      category: "TVs & Audio",
      features: [
        "شاشة QLED بدقة 4K",
        "معالج Quantum 4K",
        "معدل تحديث 120Hz",
        "HDR10+ و Dolby Atmos",
        "نظام Tizen الذكي",
      ],
      specifications: {
        "الحجم": "55 بوصة",
        "الدقة": "3840 x 2160 (4K)",
        "التقنية": "QLED",
        "معدل التحديث": "120Hz",
        "المنافذ": "4x HDMI 2.1, 2x USB",
        "الصوت": "20W Dolby Atmos",
      },
      colors: ["أسود"],
    ),
    ProductModel(
      name: "Gaming Laptop",
      image: "assets/electronics/gaming_laptop.png",
      price: "1499.99",
      rate: "4.8",
      rateCount: "1432",
      description: "لابتوب ألعاب قوي مع RTX 4060. أداء عالي للألعاب والتصميم ثلاثي الأبعاد.",
      category: "Laptops",
      features: [
        "معالج Intel Core i7 الجيل 13",
        "بطاقة RTX 4060 8GB",
        "شاشة 15.6 بوصة 165Hz",
        "تبريد متقدم بـ 3 مراوح",
        "إضاءة RGB قابلة للتخصيص",
      ],
      specifications: {
        "الشاشة": "15.6 بوصة FHD 165Hz",
        "المعالج": "Intel i7-13700H",
        "الذاكرة": "16GB DDR5",
        "التخزين": "1TB NVMe SSD",
        "البطاقة": "RTX 4060 8GB",
        "الوزن": "2.3 كجم",
      },
      colors: ["أسود", "رمادي"],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leading: SizedBox.shrink(),
        leadingWidth: 0,
        title: Row(
          children: [
            SvgPicture.asset("assets/icons/motor.svg"),
            SizedBox(width: 10),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => SearchScreen(allProducts: product),
                    ),
                  );
                },
                child: Container(
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      SizedBox(width: 12),
                      Icon(Icons.search, color: Colors.grey, size: 20),
                      SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          "ابحث عن المنتجات...",
                          style: TextStyle(color: Colors.grey, fontSize: 13),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(width: 8),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(width: 10),
            Consumer<CartProvider>(
              builder: (context, cart, child) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder:
                            (context) =>
                                CartScreen(cartItems: cart.items.keys.toList()),
                      ),
                    );
                  },
                  child: Stack(
                    children: [
                      Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.shopping_cart_outlined,
                          color: Colors.black87,
                          size: 24,
                        ),
                      ),
                      if (cart.totalQuantity > 0)
                        Positioned(
                          right: 0,
                          top: 0,
                          child: Container(
                            padding: EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                            ),
                            constraints: BoxConstraints(
                              minWidth: 18,
                              minHeight: 18,
                            ),
                            child: Text(
                              cart.totalQuantity.toString(),
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 15),
            
            /// banner
            CarouselSlider.builder(
              itemCount: items.length,
              itemBuilder:
                  (BuildContext context, int itemIndex, int pageViewIndex) =>
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: 5),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 15,
                              offset: Offset(0, 5),
                            ),
                          ],
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: EnhancedImage(
                            imagePath: items[itemIndex],
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                      ),
              options: CarouselOptions(
                height: Responsive.hp(context, 20),
                aspectRatio: 1,
                viewportFraction: 0.85,
                autoPlay: true,
                autoPlayInterval: Duration(seconds: 4),
                autoPlayAnimationDuration: Duration(milliseconds: 800),
                autoPlayCurve: Curves.easeInOut,
                enlargeCenterPage: true,
                enlargeFactor: 0.2,
              ),
            ),

            SizedBox(height: 25),

            /// category
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 15),
              child: Row(
                children: List.generate(category.length, (index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 15.0),
                    child: GestureDetector(
                      onTap: () {
                        // Navigate to category screen
                      },
                      child: Column(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  AppColors.primary.withOpacity(0.08),
                                  Colors.white,
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.primary.withOpacity(0.15),
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.primary.withOpacity(0.1),
                                  blurRadius: 12,
                                  offset: Offset(0, 4),
                                ),
                              ],
                            ),
                            width: 75,
                            height: 75,
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: EnhancedImage(
                                imagePath: category[index].image,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          SizedBox(height: 8),
                          SizedBox(
                            width: 75,
                            child: Text(
                              category[index].name,
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 11,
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
                }),
              ),
            ),

            SizedBox(height: 30),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "الإلكترونيات",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: Colors.black87,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        "أحدث المنتجات التقنية",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => AllProductsScreen(
                                products: product,
                                title: "جميع المنتجات",
                              ),
                        ),
                      );
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          Text(
                            "عرض الكل",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                              color: AppColors.primary,
                            ),
                          ),
                          SizedBox(width: 4),
                          Icon(
                            Icons.arrow_forward_ios,
                            size: 12,
                            color: AppColors.primary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: 18),

            /// products
            Container(
              height: 240,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 20),
                itemCount: product.length,
                itemBuilder: (context, index) {
                  final item = product[index];
                  return Container(
                    width: 170,
                    margin: EdgeInsets.only(right: 12),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) =>
                                    ProductDetailsScreen(product: item),
                          ),
                        );
                      },
                      child: ProductItem(
                        image: item.image,
                        name: item.name,
                        rate: item.rate,
                        rateCount: item.rateCount,
                        price: item.price,
                        product: item,
                        onTap: () {
                          context.read<CartProvider>().addToCart(item);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("تم إضافة ${item.name} إلى السلة"),
                              backgroundColor: AppColors.primary,
                              duration: Duration(seconds: 1),
                            ),
                          );
                        },
                        icon: Icon(Icons.add),
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 25),

            /// cart widget
            Consumer<CartProvider>(
              builder: (context, cart, child) {
                if (cart.itemCount == 0) return SizedBox.shrink();

                return Container(
                  margin: EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppColors.primary,
                        AppColors.primary.withOpacity(0.8),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.3),
                        blurRadius: 15,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(15),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder:
                                (context) => CartScreen(
                                  cartItems: cart.items.keys.toList(),
                                ),
                          ),
                        );
                      },
                      child: Padding(
                        padding: EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Container(
                              width: 60,
                              height: 40,
                              child: Stack(
                                children:
                                    cart.items.keys.take(2).map((product) {
                                      int index = cart.items.keys
                                          .toList()
                                          .indexOf(product);
                                      return Positioned(
                                        left: index * 20.0,
                                        child: Container(
                                          width: 35,
                                          height: 35,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: Colors.white,
                                              width: 2,
                                            ),
                                          ),
                                          child: Padding(
                                            padding: EdgeInsets.all(4),
                                            child: Image.asset(
                                              product.image,
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                        ),
                                      );
                                    }).toList(),
                              ),
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    "عرض السلة",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                  Text(
                                    "${cart.totalQuantity} منتج",
                                    style: TextStyle(
                                      color: Colors.white.withOpacity(0.9),
                                      fontSize: 12,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Icon(
                                Icons.arrow_forward_ios,
                                color: Colors.white,
                                size: 16,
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

            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

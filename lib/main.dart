import 'package:flutter/material.dart';

void main() {
  runApp(const AlsaifStoreApp());
}

class AlsaifStoreApp extends StatelessWidget {
  const AlsaifStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'متجر السيف',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7449BC),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const StoreHomePage(),
    );
  }
}

class StoreHomePage extends StatefulWidget {
  const StoreHomePage({super.key});

  @override
  State<StoreHomePage> createState() => _StoreHomePageState();
}

class _StoreHomePageState extends State<StoreHomePage> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        body: SafeArea(
          bottom: false,
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(child: _TopHeader()),
              SliverToBoxAdapter(child: _HomeContent()),
            ],
          ),
        ),
        bottomNavigationBar: _BottomNavigation(
          selectedIndex: selectedTab,
          onChanged: (index) => setState(() => selectedTab = index),
        ),
      ),
    );
  }
}

class _TopHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 8, 14, 13),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF7045B9), Color(0xFFA271DC)],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.location_on_outlined,
                color: Colors.white,
                size: 12,
              ),
              const SizedBox(width: 3),
              Text(
                'توصيل إلى صفحتك الآن، أضف عنوانك هنا',
                style: TextStyle(
                  color: Colors.white.withOpacity(.94),
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(width: 3),
              Icon(
                Icons.keyboard_arrow_down,
                color: Colors.white.withOpacity(.9),
                size: 13,
              ),
            ],
          ),
          const SizedBox(height: 9),
          Row(
            children: const [
              Expanded(
                child: _OfferChip(
                  title: 'سوبر',
                  subtitle: 'ماركت',
                  icon: Icons.local_grocery_store_outlined,
                  tint: Color(0xFF8DC36E),
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: _OfferChip(
                  title: 'بازاري',
                  subtitle: 'و أكثر',
                  icon: Icons.shopping_bag_outlined,
                  tint: Color(0xFF6A88C9),
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          Container(
            height: 39,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(.07),
                  blurRadius: 7,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: const TextField(
              textAlign: TextAlign.right,
              textDirection: TextDirection.rtl,
              style: TextStyle(fontSize: 11),
              decoration: InputDecoration(
                hintText: 'ابحث في منتجات سوق السيف',
                hintStyle: TextStyle(fontSize: 10, color: Color(0xFFB8B8B8)),
                prefixIcon: Icon(Icons.search, size: 18, color: Colors.grey),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OfferChip extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color tint;

  const _OfferChip({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.tint,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 41,
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(7),
      ),
      child: Row(
        children: [
          Icon(icon, color: tint, size: 28),
          const Spacer(),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF4B3A9D),
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(
                  color: Color(0xFF4B3A9D),
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final horizontal = constraints.maxWidth > 600 ? 28.0 : 13.0;

        return Padding(
          padding: EdgeInsets.fromLTRB(horizontal, 13, horizontal, 20),
          child: Column(
            children: [
              const _MainOfferBanner(),
              const SizedBox(height: 18),
              const _SectionTitle(title: 'تسوق حسب الفئة'),
              const SizedBox(height: 9),
              const _Categories(),
              const SizedBox(height: 13),
              const _CelebrityBanner(),
              const SizedBox(height: 11),
              const _CelebrityGrid(),
              const SizedBox(height: 9),
              const _SectionTitle(title: 'الخصومات اليوم', showArrow: true),
              const SizedBox(height: 7),
              const _ProductsRow(),
              const SizedBox(height: 14),
              const _SectionTitle(title: 'أفضل العروض', showArrow: true),
              const SizedBox(height: 7),
              const _DealsGrid(),
            ],
          ),
        );
      },
    );
  }
}

class _MainOfferBanner extends StatelessWidget {
  const _MainOfferBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 93,
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFF0759E8),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Stack(
        children: [
          Positioned(
            left: -2,
            bottom: -8,
            child: Row(
              children: [
                _ProductIllustration(
                  icon: Icons.kitchen_outlined,
                  color: Colors.grey.shade300,
                ),
                const SizedBox(width: 3),
                _ProductIllustration(
                  icon: Icons.blender_outlined,
                  color: Colors.black87,
                ),
                const SizedBox(width: 3),
                _ProductIllustration(
                  icon: Icons.microwave_outlined,
                  color: Colors.grey.shade200,
                ),
              ],
            ),
          ),
          Positioned(
            left: 14,
            bottom: 8,
            child: Text(
              '24',
              style: TextStyle(
                color: Colors.amber.shade300,
                fontSize: 41,
                height: .8,
                fontWeight: FontWeight.w900,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
          Positioned(
            right: 13,
            top: 14,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: const [
                Text(
                  'قسط كل اللي تحتاجه',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                  ),
                ),
                Text(
                  'مع تمارا',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            right: 16,
            bottom: 12,
            child: Row(
              children: const [
                _TinyPill('بدون فوائد'),
                SizedBox(width: 4),
                _TinyPill('بدون رسوم'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TinyPill extends StatelessWidget {
  final String label;

  const _TinyPill(this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white.withOpacity(.5)),
        borderRadius: BorderRadius.circular(3),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Colors.white, fontSize: 7),
      ),
    );
  }
}

class _ProductIllustration extends StatelessWidget {
  final IconData icon;
  final Color color;

  const _ProductIllustration({required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 35,
      height: 62,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.black.withOpacity(.16)),
      ),
      child: Icon(icon, size: 32, color: Colors.black.withOpacity(.65)),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final bool showArrow;

  const _SectionTitle({required this.title, this.showArrow = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        if (showArrow)
          const Icon(
            Icons.arrow_back_ios_new,
            size: 13,
            color: Color(0xFF6E48B7),
          ),
        const Spacer(),
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF6540A9),
            fontSize: 15,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

class _Categories extends StatelessWidget {
  const _Categories();

  static const items = [
    ('أجهزة منزلية', Icons.local_laundry_service_outlined),
    ('أجهزة الجوال', Icons.phone_android_outlined),
    ('عناية شخصية', Icons.spa_outlined),
    ('إلكترونيات', Icons.devices_other_outlined),
    ('ألعاب وأطفال', Icons.toys_outlined),
    ('منزل ومطبخ', Icons.kitchen_outlined),
    ('كمبيوتر', Icons.computer_outlined),
    ('إكسسوارات', Icons.watch_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 9,
        crossAxisSpacing: 5,
        childAspectRatio: 1.23,
      ),
      itemBuilder: (context, index) {
        final item = items[index];

        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              height: 42,
              width: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFEFFFFF),
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(item.$2, color: const Color(0xFF37AFC8), size: 29),
            ),
            const SizedBox(height: 3),
            Text(
              item.$1,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 8, color: Color(0xFF363636)),
            ),
          ],
        );
      },
    );
  }
}

class _CelebrityBanner extends StatelessWidget {
  const _CelebrityBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 92,
      width: double.infinity,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6040B8), Color(0xFF9344B6)],
          begin: Alignment.centerRight,
          end: Alignment.centerLeft,
        ),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Stack(
        children: [
          Positioned(
            right: 3,
            bottom: -12,
            child: _Avatar(
              icon: Icons.face_3,
              size: 91,
              background: const Color(0xFFB7DCCB),
              foreground: const Color(0xFF143A35),
            ),
          ),
          Positioned(
            left: 3,
            bottom: -12,
            child: _Avatar(
              icon: Icons.face_6,
              size: 91,
              background: const Color(0xFFE6C5AF),
              foreground: const Color(0xFF5C2D28),
            ),
          ),
          const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'متجر و منتجات',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  'المشاهير',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    height: .9,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'اكتشف اختيارات المشاهير المفضلة',
                  style: TextStyle(color: Colors.white, fontSize: 8),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  final IconData icon;
  final double size;
  final Color background;
  final Color foreground;

  const _Avatar({
    required this.icon,
    required this.size,
    required this.background,
    required this.foreground,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: background,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withOpacity(.35), width: 2),
      ),
      child: Icon(icon, size: size * .82, color: foreground),
    );
  }
}

class _CelebrityGrid extends StatelessWidget {
  const _CelebrityGrid();

  static const people = [
    ('رغد راشد', Icons.face_4, Color(0xFFF4D7B9), Color(0xFF6C352D)),
    ('أمل الدوسري', Icons.face_2, Color(0xFFD5E6B2), Color(0xFF4D312C)),
    ('حسن قاسم', Icons.face_6, Color(0xFFBBD9DB), Color(0xFF2D4B59)),
    ('حاتم فارع', Icons.face_3, Color(0xFFD4B9B1), Color(0xFF303C55)),
    ('فهد نبيل', Icons.face, Color(0xFFF2D7BF), Color(0xFF553329)),
    ('غادة مريم', Icons.face_5, Color(0xFFC8DCDC), Color(0xFF725044)),
    ('ناصر الحربي', Icons.face_6, Color(0xFFD8C3BA), Color(0xFF263C48)),
    ('سارة المشهدي', Icons.face_3, Color(0xFFBBD8BF), Color(0xFF345246)),
    ('ولاء حداد', Icons.face_2, Color(0xFFF0D9B7), Color(0xFF5A3933)),
    ('أنوار سعيد', Icons.face_4, Color(0xFFC8D8E2), Color(0xFF384B62)),
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: people.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 9,
        mainAxisSpacing: 5,
        childAspectRatio: 2.08,
      ),
      itemBuilder: (context, index) {
        final person = people[index];

        return Row(
          children: [
            _Avatar(
              icon: person.$2,
              size: 54,
              background: person.$3,
              foreground: person.$4,
            ),
            const SizedBox(width: 4),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'اختيارات',
                    style: TextStyle(color: Colors.grey.shade500, fontSize: 6),
                  ),
                  Text(
                    person.$1,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFF3C3C3C),
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(top: 3),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6841B2),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: const Text(
                      'تسوق الآن',
                      style: TextStyle(color: Colors.white, fontSize: 6),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ProductsRow extends StatelessWidget {
  const _ProductsRow();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 166,
      child: ListView(
        scrollDirection: Axis.horizontal,
        reverse: true,
        physics: const BouncingScrollPhysics(),
        children: const [
          _ProductCard(
            title: 'سماعات لاسلكية أبيض',
            details: 'سماعة بلوتوث عازلة للضوضاء',
            price: '4,950.54',
            oldPrice: '5,900.00',
            icon: Icons.earbuds_outlined,
            iconColor: Color(0xFFF3F3F3),
          ),
          SizedBox(width: 8),
          _ProductCard(
            title: 'شاحن متنقل قوي',
            details: 'شاحن سريع ومحمول للأجهزة',
            price: '1,876',
            oldPrice: '2,200',
            icon: Icons.battery_charging_full,
            iconColor: Color(0xFF232323),
          ),
          SizedBox(width: 8),
          _ProductCard(
            title: 'ساعة ذكية رياضية',
            details: 'ساعة ذكية متعددة الاستخدام',
            price: '299',
            oldPrice: '399',
            icon: Icons.watch_outlined,
            iconColor: Color(0xFF202020),
          ),
        ],
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final String title;
  final String details;
  final String price;
  final String oldPrice;
  final IconData icon;
  final Color iconColor;

  const _ProductCard({
    required this.title,
    required this.details,
    required this.price,
    required this.oldPrice,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 142,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(5),
          border: Border.all(color: const Color(0xFFE2E2E2)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.05),
              blurRadius: 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            SizedBox(
              height: 84,
              child: Stack(
                children: [
                  Center(child: Icon(icon, size: 54, color: iconColor)),
                  Positioned(
                    top: 5,
                    right: 5,
                    child: Icon(
                      Icons.favorite_border,
                      size: 16,
                      color: Colors.grey.shade400,
                    ),
                  ),
                  Positioned(
                    left: 5,
                    bottom: 5,
                    child: Container(
                      width: 22,
                      height: 22,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF7040B9),
                      ),
                      child: const Icon(
                        Icons.add,
                        color: Colors.white,
                        size: 15,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 7),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 8,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    details,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 7, color: Colors.grey.shade500),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'ريال',
                        style: TextStyle(
                          fontSize: 7,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(width: 3),
                      Text(
                        price,
                        style: const TextStyle(
                          color: Color(0xFF6841B2),
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        'ريال',
                        style: TextStyle(
                          fontSize: 6,
                          color: Colors.grey.shade400,
                        ),
                      ),
                      const SizedBox(width: 2),
                      Text(
                        oldPrice,
                        style: TextStyle(
                          decoration: TextDecoration.lineThrough,
                          fontSize: 7,
                          color: Colors.grey.shade400,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Icon(
                        Icons.local_shipping_outlined,
                        size: 10,
                        color: Colors.grey.shade500,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        'شحن مجاني',
                        style: TextStyle(
                          fontSize: 6,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DealsGrid extends StatelessWidget {
  const _DealsGrid();

  @override
  Widget build(BuildContext context) {
    const deals = [
      ('مكيفات اقتصادية', Icons.ac_unit_outlined, Color(0xFF1B85D9)),
      (
        'غسالات مختارة',
        Icons.local_laundry_service_outlined,
        Color(0xFF0C6ADE),
      ),
      ('مكملات غذائية', Icons.medical_services_outlined, Color(0xFF0567D8)),
      ('جوالات اقتصادية', Icons.smartphone_outlined, Color(0xFF176FE2)),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: deals.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 11,
        childAspectRatio: 1.92,
      ),
      itemBuilder: (context, index) {
        final deal = deals[index];

        return Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: deal.$3,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Stack(
            children: [
              Positioned(
                left: 6,
                bottom: -3,
                child: Icon(
                  deal.$2,
                  size: 43,
                  color: Colors.white.withOpacity(.8),
                ),
              ),
              Positioned(
                right: 8,
                top: 8,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      deal.$1,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 9,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(3),
                      ),
                      child: const Text(
                        'تسوق الآن',
                        style: TextStyle(color: Color(0xFF1258C9), fontSize: 6),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _BottomNavigation extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const _BottomNavigation({
    required this.selectedIndex,
    required this.onChanged,
  });

  static const labels = ['الرئيسية', 'التصنيفات', 'العروض', 'السلة', 'حسابي'];

  static const icons = [
    Icons.home_outlined,
    Icons.grid_view_rounded,
    Icons.local_offer_outlined,
    Icons.shopping_cart_outlined,
    Icons.person_outline,
  ];

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 12,
      color: Colors.white,
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 65,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(labels.length, (index) {
              final selected = selectedIndex == index;

              return Expanded(
                child: InkWell(
                  onTap: () => onChanged(index),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        icons[index],
                        size: 21,
                        color: selected
                            ? const Color(0xFF7545BD)
                            : const Color(0xFF777777),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        labels[index],
                        style: TextStyle(
                          fontSize: 8,
                          color: selected
                              ? const Color(0xFF7545BD)
                              : const Color(0xFF777777),
                          fontWeight: selected
                              ? FontWeight.w800
                              : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}

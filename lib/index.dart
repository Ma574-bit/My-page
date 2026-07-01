import 'package:flutter/material.dart';

class GreenPointProfileScreen extends StatefulWidget {
  const GreenPointProfileScreen({super.key});

  @override
  State<GreenPointProfileScreen> createState() => _GreenPointProfileScreenState();
}

class _GreenPointProfileScreenState extends State<GreenPointProfileScreen> {
  int _currentIndex = 3; // 'Profile' is active (index 3)

  @override
  Widget build(BuildContext context) {
    // Theme colors
    const primaryGreen = Color(0xFF1E88E5); // fallback primary
    const gpGreen = Color(0xFF2E7D32); // GreenPoint deep green
    const gpLightGreen = Color(0xFFEAF6EA); // Light background green
    const gpBackground = Color(0xFFF6F8F6); // Soft minty grey background
    const gpGrey = Color(0xFF757575); // Standard grey

    return Scaffold(
      backgroundColor: gpBackground,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: gpGreen,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.eco,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'GreenPoint',
              style: TextStyle(
                color: gpGreen,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Stack(
              alignment: Alignment.topRight,
              children: [
                IconButton(
                  icon: const Icon(Icons.notifications_none_outlined, color: Colors.black87, size: 28),
                  onPressed: () {},
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. PROFILE CARD
              _buildProfileCard(gpGreen, gpLightGreen, gpGrey),
              const SizedBox(height: 16),

              // 2. MASCOT SPEECH BUBBLE BANNER
              _buildMascotBanner(gpLightGreen, gpGreen),
              const SizedBox(height: 16),

              // 3. STREAK/DAILY TRACKER CARD
              _buildStreakCard(gpGreen, gpLightGreen, gpGrey),
              const SizedBox(height: 16),

              // 4. ACHIEVEMENTS SECTION
              _buildAchievementsSection(gpGreen, gpGrey),
              const SizedBox(height: 16),

              // 5. TRANSACTION HISTORY SECTION
              _buildTransactionHistory(gpGreen, gpGrey),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: gpGreen,
        unselectedItemColor: gpGrey,
        selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
        unselectedLabelStyle: const TextStyle(fontSize: 12),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.storefront_outlined),
            activeIcon: Icon(Icons.storefront),
            label: 'Partner Store',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.qr_code_scanner_outlined),
            activeIcon: Icon(Icons.qr_code_scanner),
            label: 'Scan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildProfileCard(Color gpGreen, Color gpLightGreen, Color gpGrey) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left: Avatar Stack
          Stack(
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: gpLightGreen, width: 3),
                  image: const DecorationImage(
                    image: AssetImage('assets/images/avatar.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 4,
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.camera_alt_outlined,
                    size: 16,
                    color: Colors.black54,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(width: 16),
          // Right details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'Mr. G',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: gpLightGreen,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.eco_outlined, size: 12, color: gpGreen),
                          const SizedBox(width: 2),
                          Text(
                            'Level 5',
                            style: TextStyle(
                              color: gpGreen,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                const Text(
                  'รักษ์โลกในแบบของเรา 🍃',
                  style: TextStyle(
                    color: Colors.black54,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: '350 XP ',
                            style: TextStyle(
                              color: gpGreen,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          const TextSpan(
                            text: '/ 500 XP',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: 350 / 500,
                    backgroundColor: Colors.grey.shade200,
                    valueColor: AlwaysStoppedAnimation<Color>(gpGreen),
                    minHeight: 6,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'อีก 150 XP เพื่อเลื่อนเป็น Level 6',
                  style: TextStyle(
                    color: gpGrey,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMascotBanner(Color gpLightGreen, Color gpGreen) {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [gpLightGreen.withOpacity(0.5), gpLightGreen],
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      child: Row(
        children: [
          // Mascot Image
          Image.asset(
            'assets/images/mascot.png',
            height: 80,
            fit: BoxFit.contain,
          ),
          const SizedBox(width: 8),
          // Custom Speech Bubble
          Expanded(
            child: Stack(
              alignment: Alignment.centerLeft,
              children: [
                // Speech bubble background container
                Container(
                  margin: const EdgeInsets.only(left: 8.0),
                  padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'ยอดเยี่ยมมาก! คุณกำลังช่วยโลก ไปพร้อมกับสร้างสิ่งดีๆ ให้ตัวเอง',
                    style: TextStyle(
                      fontSize: 11.5,
                      color: Colors.black87,
                      fontWeight: FontWeight.w500,
                      height: 1.4,
                    ),
                  ),
                ),
                // Tiny left triangle arrow for speech bubble
                Positioned(
                  left: 3,
                  child: RotationTransition(
                    turns: const AlwaysStoppedAnimation(45 / 360),
                    child: Container(
                      width: 10,
                      height: 10,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Right leaf faded watermark icon
          Opacity(
            opacity: 0.15,
            child: Icon(
              Icons.eco,
              size: 44,
              color: gpGreen,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStreakCard(Color gpGreen, Color gpLightGreen, Color gpGrey) {
    // Days list: Monday to Sunday
    final days = ['จ.', 'อ.', 'พ.', 'พฤ.', 'ศ.', 'ส.', 'อา.'];
    // Checked status: Mon-Sat true, Sun false
    final checked = [true, true, true, true, true, true, false];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Flame circle indicator
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: gpLightGreen,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.local_fire_department,
                  color: Colors.green,
                  size: 28,
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ใช้แอปต่อเนื่อง',
                    style: TextStyle(
                      color: gpGrey,
                      fontSize: 12,
                    ),
                  ),
                  const Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        '12 ',
                        style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                      Text(
                        'วัน',
                        style: TextStyle(
                          color: Colors.green,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const Spacer(),
              // Row of day indicators
              Row(
                children: List.generate(7, (index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3.0),
                    child: Column(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            color: checked[index] ? Colors.green : Colors.grey.shade200,
                            shape: BoxShape.circle,
                          ),
                          child: checked[index]
                              ? const Icon(Icons.check, color: Colors.white, size: 12)
                              : null,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          days[index],
                          style: TextStyle(
                            fontSize: 10,
                            color: gpGrey,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
            ],
          ),
          const Divider(height: 24, thickness: 0.8),
          Text(
            'เก่งมาก! รักษ์โลกอย่างต่อเนื่อง',
            style: TextStyle(
              color: Colors.black87,
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementsSection(Color gpGreen, Color gpGrey) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Achievements',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
            GestureDetector(
              onTap: () {},
              child: Text(
                'ดูทั้งหมด >',
                style: TextStyle(
                  color: gpGreen,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _buildBadgeItem('assets/images/badge_starter.png', 'Eco Starter', null),
              _buildBadgeItem('assets/images/badge_shopper.png', 'Green Shopper', null),
              _buildBadgeItem('assets/images/badge_explorer.png', 'Eco Explorer', null),
              _buildBadgeItem(null, 'No Plastic', const Color(0xFFFFD54F)), // custom Gold design
              _buildBadgeItem(null, 'Eco Hero', Colors.grey.shade400, isLocked: true), // custom Locked design
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildBadgeItem(String? imageAsset, String label, Color? customBg, {bool isLocked = false}) {
    return Padding(
      padding: const EdgeInsets.only(right: 14.0),
      child: Column(
        children: [
          Container(
            width: 65,
            height: 65,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: customBg ?? Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: imageAsset != null
                ? ClipOval(
                    child: Image.asset(
                      imageAsset,
                      fit: BoxFit.cover,
                    ),
                  )
                : Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: isLocked
                          ? LinearGradient(
                              colors: [Colors.grey.shade300, Colors.grey.shade400],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            )
                          : const LinearGradient(
                              colors: [Color(0xFFFFF176), Color(0xFFFFB300)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                      border: Border.all(
                        color: isLocked ? Colors.grey.shade400 : const Color(0xFFFF8F00),
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child: Icon(
                        isLocked ? Icons.lock_outline : Icons.card_giftcard,
                        color: isLocked ? Colors.white70 : const Color(0xFFE65100),
                        size: 28,
                      ),
                    ),
                  ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: isLocked ? Colors.grey : Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTransactionHistory(Color gpGreen, Color gpGrey) {
    // Transaction details
    final items = [
      {
        'title': 'สแกน QR code ที่ร้านกระเจี๊ยบ',
        'subtitle': '02/09/2568  •  14:32  •  Cha-ji Coffee',
        'points': '+10 XP',
        'isPositive': true,
        'type': 'scan',
      },
      {
        'title': 'สแกน QR code ที่ร้านลูกชิ้นอ้วน',
        'subtitle': '01/09/2568  •  10:18  •  ร้านลูกชิ้นอ้วน',
        'points': '+5 XP',
        'isPositive': true,
        'type': 'scan',
      },
      {
        'title': 'แลกกระบอกน้ำตราหมี',
        'subtitle': '03/08/2568  •  17:45  •  GreenPoint Shop',
        'points': '-50 XP',
        'isPositive': false,
        'type': 'redeem',
      },
      {
        'title': 'โบนัสกิจกรรม แต้ม x2',
        'subtitle': '28/07/2568  •  09:20  •  งาน Green Life',
        'points': '+20 XP',
        'isPositive': true,
        'type': 'bonus',
      },
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'ประวัติการทำรายการ',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),
              GestureDetector(
                onTap: () {},
                child: Text(
                  'ดูทั้งหมด >',
                  style: TextStyle(
                    color: gpGreen,
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: items.length,
            separatorBuilder: (context, index) => const Divider(height: 16, thickness: 0.5),
            itemBuilder: (context, index) {
              final item = items[index];

              IconData iconData;
              Color iconBg;
              Color iconColor;

              if (item['type'] == 'scan') {
                iconData = Icons.qr_code_scanner;
                iconBg = const Color(0xFFEAF6EA);
                iconColor = Colors.green.shade700;
              } else if (item['type'] == 'redeem') {
                iconData = Icons.card_giftcard;
                iconBg = const Color(0xFFFFEBEE);
                iconColor = Colors.red.shade700;
              } else {
                iconData = Icons.star_border;
                iconBg = const Color(0xFFEAF6EA);
                iconColor = Colors.green.shade700;
              }

              return Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: iconBg,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(iconData, color: iconColor, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['title'] as String,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                            color: Colors.black87,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 3),
                        Text(
                          item['subtitle'] as String,
                          style: TextStyle(
                            color: gpGrey,
                            fontSize: 11,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    item['points'] as String,
                    style: TextStyle(
                      color: (item['isPositive'] as bool) ? Colors.green.shade700 : Colors.red.shade700,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.chevron_right,
                    color: Colors.grey.shade400,
                    size: 20,
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

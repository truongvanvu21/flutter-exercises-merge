import 'package:flutter/material.dart';

class LocationList_2 extends StatelessWidget {
  const LocationList_2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: _biudAppBar(context),
      body: SafeArea(child: mybody()),
    );
  }

  PreferredSizeWidget _biudAppBar(BuildContext context) {
    return PreferredSize(
      preferredSize: Size.fromHeight(80),
      child: Container(
        color: Colors.blue,
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.black),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            Text("Xung quanh vị trí hiện tại", style: TextStyle(fontSize: 14)),
            Text("23 thg 10 - 24 thg 10", style: TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Widget mybody() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _ActionButton(icon: Icons.sort, label: 'Sắp xếp'),
              _ActionButton(icon: Icons.tune, label: 'Lọc'),
              _ActionButton(icon: Icons.map_outlined, label: 'Bản đồ'),
            ],
          ),
        ),

        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              '757 chỗ nghỉ',
              style: TextStyle(color: const Color.fromARGB(203, 20, 20, 20)),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            // padding: ,
            itemCount: hotelList.length,
            itemBuilder: (context, index) {
              final hotel = hotelList[index];
              return _HotelCard(hotel: hotel);
            },
          ),
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  const _ActionButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.black),
        SizedBox(width: 8),
        Text(label, style: TextStyle(fontWeight: FontWeight.w600)),
      ],
    );
  }
}

class Hotel {
  final String name;
  final int rating;
  final double score;
  final String description;
  final String price;
  final String distance;
  final bool isBreakfastIncluded;
  final String imagePath;
  final bool isVilla;
  final bool noPrepaymentRequired;

  Hotel({
    required this.name,
    required this.rating,
    required this.score,
    required this.description,
    required this.price,
    required this.distance,
    required this.isBreakfastIncluded,
    required this.imagePath,
    this.isVilla = false,
    this.noPrepaymentRequired = false,
  });
}

final List<Hotel> hotelList = [
  Hotel(
    name: 'aNhill Boutique',
    rating: 4,
    score: 9.5,
    description: '1 suite riêng tư: 1 giường',
    price: 'US\$109',
    distance: '0,6km',
    isBreakfastIncluded: true,
    imagePath: 'resource/images_villa1.jpg',
  ),
  Hotel(
    name: 'An Nam Hue Boutique',
    rating: 4,
    score: 9.2,
    description: '1 phòng khách sạn: 1 giường',
    price: 'US\$20',
    distance: '0,9km',
    isBreakfastIncluded: true,
    imagePath: 'resource/images_villa2.jpg',
  ),
  Hotel(
    name: 'Huế Jade Hill Villa',
    rating: 3,
    score: 8.0,
    description:
        '1 biệt thự nguyên căn - 1.000 m²: 4 giường - 3 phòng ngủ - 1 phòng khách - 3 phòng tắm',
    price: 'US\$285',
    distance: '1,3km',
    isBreakfastIncluded: false,
    isVilla: true,
    noPrepaymentRequired: true,
    imagePath: 'resource/images_villa3.jpg',
  ),
];

class _HotelCard extends StatelessWidget {
  final Hotel hotel;
  const _HotelCard({required this.hotel});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 7),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    hotel.imagePath,
                    width: 130,
                    height: 180,
                    fit: BoxFit.cover,
                  ),
                ),
                if (hotel.isBreakfastIncluded)
                  Positioned(
                    left: 0,
                    top: 0,
                    right: 0,
                    child: Container(
                      alignment: Alignment.center,
                      padding: EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(255, 36, 112, 38),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(8),
                          topRight: Radius.circular(8),
                        ),
                      ),
                      child: Text(
                        'Bao bữa sáng',
                        style: TextStyle(color: Colors.white, fontSize: 14),
                      ),
                    ),
                  ),
              ],
            ),
            SizedBox(width: 10),

            Expanded(
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        hotel.name,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Icon(Icons.favorite_border, color: Colors.grey),
                    ],
                  ),
                  SizedBox(height: 3),
                  _buidRatingStars(hotel.rating),
                  SizedBox(height: 3),
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 12, 91, 156),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          hotel.score.toString(),
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      SizedBox(width: 6),
                      Text(
                        hotel.score >= 9.5
                            ? 'Xuất sắc'
                            : hotel.score >= 9
                            ? 'Tuyệt hảo'
                            : 'Rất tốt',
                      ),
                      SizedBox(width: 4),
                      Text(
                        '- ${hotel.isVilla ? '1' : '95'} đánh giá',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 6),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 14,
                        color: Colors.black54,
                      ),
                      SizedBox(width: 4),
                      Text(
                        'Huế · Cách bạn ${hotel.distance}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Container(
                    alignment: Alignment.centerRight,
                    child: Text(
                      hotel.description,
                      style: const TextStyle(fontSize: 13),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.right,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      hotel.price,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  SizedBox(height: 3),
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'Đã bao gồm thuế và phí',
                      style: TextStyle(fontSize: 11, color: Colors.black54),
                    ),
                  ),
                  if (hotel.noPrepaymentRequired)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'Chỉ còn 1 căn với giá này trên Booking.com',
                            style: TextStyle(fontSize: 11, color: Colors.red),
                          ),
                          Container(
                            padding: EdgeInsets.only(top: 4),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Icon(
                                  Icons.check,
                                  size: 14,
                                  color: Colors.black,
                                ),
                                SizedBox(width: 4),
                                Text(
                                  'Không cần thanh toán trước',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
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

Widget _buidRatingStars(int count) {
  return Row(
    children: List.generate(
      5,
      (index) => Icon(
        index < count ? Icons.star : Icons.star_border,
        color: Colors.orange,
        size: 14,
      ),
    ),
  );
}

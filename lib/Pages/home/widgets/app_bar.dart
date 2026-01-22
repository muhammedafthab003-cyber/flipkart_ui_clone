import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({Key? key}) : super(key: key);

  @override
  Size get preferredSize => const Size.fromHeight(70);

  @override
  Widget build(BuildContext context) {
    final double statusBarHeight = MediaQuery.of(context).padding.top;
    return Container(
      height: preferredSize.height + statusBarHeight,
      width: double.infinity,
      padding: EdgeInsets.only(top: statusBarHeight, left: 16, right: 16, bottom: 12),
      color:  Color(0xFF2874F0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            children: [
              Image.asset('assets/icons/Flipkart Logo.png', height: 36),
               SizedBox(width: 8),
              Text(
                'Flipkart',
                style:  TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                  color: Colors.white,
                  shadows: [Shadow(color: Colors.black26, offset: Offset(0, 1), blurRadius: 3)],
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
           SizedBox(width: 16),

          
          Expanded(
            flex: 5,
            child: Container(
              height: 40,
              padding:  EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12.withOpacity(0.1),
                    blurRadius: 6,
                    offset:  Offset(0, 2),
                  ),
                ],
              ),
              alignment: Alignment.centerLeft,
              child: TextField(
                decoration: InputDecoration(
                  isDense: true,
                  border: InputBorder.none,
                  icon:  Icon(Icons.search, size: 18, color: Colors.grey),
                  hintText: 'Search for products, brands and more',
                  hintStyle:  TextStyle(color: Colors.grey, fontSize: 15),
                ),
                style:  TextStyle(fontSize: 15, color: Colors.black87),
              ),
            ),
          ),
          const SizedBox(width: 16),

          SizedBox(
            height: 40,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: Image.asset('assets/icons/Grocery logo.png', height: 14),
              label:  Text(
                'Grocery',
                style: TextStyle(
                    color: Colors.black87, fontWeight: FontWeight.w600, fontSize: 15),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                elevation: 2,
                padding:  EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}











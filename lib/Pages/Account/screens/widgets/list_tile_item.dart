import 'package:flutter/material.dart';

class ListTileItem extends StatelessWidget {
  final IconData iconData;
  final String title;
  final String? subtitle;

  const ListTileItem({super.key, required this.iconData, required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(iconData, color: Colors.blue),
      title: Text(title),
      subtitle: subtitle != null ? Text(subtitle!, style: const TextStyle(fontSize: 12)) : null,
      trailing: const Icon(Icons.chevron_right),
      onTap: () {},
    );
  }
}

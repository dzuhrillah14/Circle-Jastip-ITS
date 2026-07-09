import 'package:flutter/material.dart';

import '../models/quick_reply_model.dart';

class QuickReply extends StatelessWidget {
  final Function(String) onSelected;

  const QuickReply({
    super.key,
    required this.onSelected,
  });

  static const List<QuickReplyModel> replies = [
    QuickReplyModel(
      title: "Broadcast",
      message:
      "Halo kak 👋\nSaya membuka jastip baru.\nSilakan order sebelum deadline ya 🙏",
    ),

    QuickReplyModel(
      title: "Pesanan Sampai",
      message:
      "Halo kak 👋\nPesanan kakak sudah sampai dengan aman.\nSilakan lakukan pengecekan ya 🙏",
    ),

    QuickReplyModel(
      title: "Tagihan",
      message:
      "Halo kak 👋\nBerikut detail tagihan pembayaran pesanan kakak.\nSilakan lakukan pembayaran ya 🙏",
    ),

    QuickReplyModel(
      title: "Diproses",
      message:
      "Halo kak 👋\nPesanan kakak sedang kami proses.\nMohon ditunggu ya 🙏",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: replies.map((reply) {
        return ActionChip(
          label: Text(reply.title),
          onPressed: () {
            onSelected(reply.message);
          },
        );
      }).toList(),
    );
  }
}
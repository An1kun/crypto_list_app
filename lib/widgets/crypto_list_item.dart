import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/crypto_assets.dart';

class CryptoListItem extends StatelessWidget {
  final CryptoAsset asset;
  final Color colorIcon;
  final NumberFormat usCurrencyFormatter = NumberFormat('#,##0.00', 'en_US');

  CryptoListItem({
    super.key,
    required this.asset,
    required this.colorIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          _buildIcon(),
          const SizedBox(width: 16),
          Expanded(
            child: _buildContent(),
          ),
        ],
      ),
    );
  }

  Widget _buildIcon() {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        color: colorIcon,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Center(),
    );
  }

  Widget _buildContent() {
    final double price = double.tryParse(asset.priceUsd) ?? 0.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              asset.symbol,
              style: TextStyle(
                fontFamily: 'SF Pro Text',
                fontWeight: FontWeight.w600,
                fontSize: 17,
                height: 24 / 17,
                letterSpacing: -0.41,
                color: Colors.black.withOpacity(0.8),
              ),
            ),
            Text(
              '\$${usCurrencyFormatter.format(price)}',
              style: const TextStyle(
                fontFamily: 'SF Pro Text',
                fontWeight: FontWeight.w700,
                fontSize: 16,
                height: 24 / 17,
                letterSpacing: -0.41,
                color: Color.fromARGB(255, 0, 0, 0),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
      ],
    );
  }
}

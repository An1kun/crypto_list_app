import 'package:flutter/material.dart';
import '../models/crypto_assets.dart';
import 'crypto_list_item.dart';

class CryptoListBody extends StatelessWidget {
  final List<CryptoAsset> cryptoAssets;
  final List<Color> containerColors;
  final ScrollController scrollController;
  final bool isLoading;
  final bool hasMoreData;

  const CryptoListBody({
    super.key,
    required this.cryptoAssets,
    required this.containerColors,
    required this.scrollController,
    required this.isLoading,
    required this.hasMoreData,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading && cryptoAssets.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return ListView.builder(
      controller: scrollController,
      padding: const EdgeInsets.all(16),
      itemCount: cryptoAssets.length + (hasMoreData ? 1 : 0),
      itemBuilder: (context, index) {
        if (index == cryptoAssets.length) {
          return _buildLoadingIndicator();
        }

        return CryptoListItem(
          asset: cryptoAssets[index],
          colorIcon: containerColors[index],
        );
      },
    );
  }

  Widget _buildLoadingIndicator() {
    return Container(
      padding: const EdgeInsets.all(16),
      alignment: Alignment.center,
      child: isLoading
          ? const CircularProgressIndicator()
          : const SizedBox.shrink(),
    );
  }
}

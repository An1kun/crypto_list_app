import 'package:flutter/material.dart';
import '../models/crypto_assets.dart';
import '../services/crypto_api_services.dart';
import '../utils/color_generator.dart';
import '../widgets/crypto_list_body.dart';

class CryptoListScreen extends StatefulWidget {
  const CryptoListScreen({super.key});

  @override
  State<CryptoListScreen> createState() => _CryptoListScreenState();
}

class _CryptoListScreenState extends State<CryptoListScreen> {
  final CryptoApiService _apiService = CryptoApiService();
  final ScrollController _scrollController = ScrollController();

  List<CryptoAsset> _cryptoAssets = [];
  List<Color> _containerColors = [];
  bool _isLoading = false;
  bool _hasMoreData = true;
  int _currentOffset = 0;
  static const int _limit = 15;

  @override
  void initState() {
    super.initState();
    _loadInitialData();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      _loadMoreData();
    }
  }

  Future<void> _loadInitialData() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final assets = await _apiService.getAssets(
        limit: _limit,
        offset: 0,
      );

      setState(() {
        _cryptoAssets = assets;
        _containerColors = ColorGenerator.generateColorList(assets.length);
        _currentOffset = _limit;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      _showErrorSnackBar('Failed to load data: $e');
    }
  }

  Future<void> _loadMoreData() async {
    if (_isLoading || !_hasMoreData) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final newAssets = await _apiService.getAssets(
        limit: _limit,
        offset: _currentOffset,
      );

      setState(() {
        if (newAssets.isEmpty) {
          _hasMoreData = false;
        } else {
          _cryptoAssets.addAll(newAssets);
          _containerColors
              .addAll(ColorGenerator.generateColorList(newAssets.length));
          _currentOffset += _limit;
        }
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      _showErrorSnackBar('Failed to load more data: $e');
    }
  }

  void _showErrorSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Crypto Assets',
          style: TextStyle(
            fontFamily: 'SF Pro Text',
            fontWeight: FontWeight.w600,
            fontSize: 17,
            height: 24 / 17,
            letterSpacing: -0.41,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: CryptoListBody(
        cryptoAssets: _cryptoAssets,
        containerColors: _containerColors,
        scrollController: _scrollController,
        isLoading: _isLoading,
        hasMoreData: _hasMoreData,
      ),
    );
  }
}

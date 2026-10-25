import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kashop/common/widgets/custom_text.dart';
import 'package:kashop/core/constants/app_colors.dart';
import 'package:kashop/core/errors/server_exception.dart';
import 'package:kashop/features/data/source/locatoion_service.dart';

class HomeAppBar extends StatefulWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  State<HomeAppBar> createState() => _HomeAppBarState();
}

class _HomeAppBarState extends State<HomeAppBar> {
  final _locationService = const LocationService();

  String? _address;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _fetchLocation();
  }

  Future<void> _fetchLocation() async {
    if (_isLoading) return;
    setState(() => _isLoading = true);

    try {
      final position = await _locationService.getCurrentPosition();
      final address = await _locationService.getAddressFromPosition(position);
           debugPrint('Latitude: ${position.latitude}');
            debugPrint('Longitude: ${position.longitude}');
            debugPrint('Address: $address');
      if (!mounted) return;
      setState(() => _address = address);
    } on LocationException catch (e) {
      _showMessage(e.message);
    } catch (e, stackTrace) {
      debugPrint('Location error: $e');
      debugPrint('$stackTrace');
      _showMessage('صار خطأ، حاول مرة ثانية.');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      centerTitle: false,
      toolbarHeight: widget.preferredSize.height,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomText(
            text: "ShopEase",
            color: AppColors.primaryColor,
            fontWeight: FontWeight.bold,
          ),
          const SizedBox(height: 2),
          _LocationRow(
            address: _address,
            isLoading: _isLoading,
            onTap: _fetchLocation,
          ),
        ],
      ),
      actions:  [
        Padding(
          padding: EdgeInsets.only(right: 20, left: 8),
          child: Icon(CupertinoIcons.bell, color: AppColors.textColor),
        ),
      ],
    );
  }
}

class _LocationRow extends StatelessWidget {
  const _LocationRow({
    required this.address,
    required this.isLoading,
    required this.onTap,
  });

  final String? address;
  final bool isLoading;
  final VoidCallback onTap;

  String get _label {
    if (isLoading) return 'جاري تحديد الموقع...';
    return address ?? 'اضغط لتحديد موقعك';
  }

  @override
  Widget build(BuildContext context) {
    final maxWidth = MediaQuery.of(context).size.width * 0.6;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            CupertinoIcons.location_solid,
            size: 14,
            color: AppColors.primaryColor,
          ),
          const SizedBox(width: 4),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: Text(
              _label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColors.textColor,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
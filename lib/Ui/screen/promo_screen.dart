import 'package:apex_investment_project/models/banner_model.dart';
import 'package:apex_investment_project/services/api_service.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class PromoScreen extends StatefulWidget {
  final BannerModel banner;
  final Widget nextScreen;

  const PromoScreen({
    super.key,
    required this.banner,
    required this.nextScreen,
  });

  @override
  State<PromoScreen> createState() => _PromoScreenState();
}

class _PromoScreenState extends State<PromoScreen> {
  bool _navigated = false;

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _closePromo() async {
    if (_navigated || !mounted) return;

    _navigated = true;
    await BannerApiService.markBannerAsSeen(widget.banner.id);

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => widget.nextScreen),
    );
  }

  Future<void> _onBannerTap() async {
    if (widget.banner.canOpenExternalLink) {
      final uri = Uri.tryParse(widget.banner.actionLink);
      if (uri != null) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          GestureDetector(
            onTap: _onBannerTap,
            child: Image.network(
              widget.banner.image,
              height: double.infinity,
              width: double.infinity,
              frameBuilder: (context, child, frame, wasSynchronouslyLoaded) {
                if (wasSynchronouslyLoaded || frame != null) {
                  return AnimatedOpacity(
                    opacity: 1,
                    duration: const Duration(milliseconds: 350),
                    child: child,
                  );
                }

                return const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                );
              },
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return const Center(
                  child: CircularProgressIndicator(color: Colors.white),
                );
              },
              errorBuilder: (context, error, stackTrace) {
                return const Center(
                  child: Icon(
                    Icons.broken_image_outlined,
                    size: 48,
                    color: Colors.white70,
                  ),
                );
              },
            ),
          ),
          Positioned(
            top: 48,
            right: 18,
            child: GestureDetector(
              onTap: _closePromo,
              child: Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.55),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.close, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

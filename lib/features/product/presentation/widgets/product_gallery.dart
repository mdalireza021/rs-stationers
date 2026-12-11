import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../domain/entities/product_details.dart';

/// Swipeable pictures; tap to zoom.
class ProductGallery extends StatefulWidget {
  const ProductGallery({super.key, required this.pictures});

  final List<ProductImage> pictures;

  @override
  State<ProductGallery> createState() => _ProductGalleryState();
}

class _ProductGalleryState extends State<ProductGallery> {
  var _page = 0;
  final _controller = PageController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _zoom(ProductImage picture) {
    showDialog<void>(
      context: context,
      builder: (context) => Dialog.fullscreen(
        child: Scaffold(
          appBar: AppBar(leading: const CloseButton()),
          body: InteractiveViewer(
            maxScale: 5,
            child: Center(
              child: AppNetworkImage(
                url: picture.fullSizeUrl ?? picture.url,
                label: picture.altText,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final pictures = widget.pictures;
    return Column(
      children: [
        AspectRatio(
          aspectRatio: 1,
          child: pictures.isEmpty
              ? const AppNetworkImage(url: null)
              : PageView.builder(
                  controller: _controller,
                  itemCount: pictures.length,
                  onPageChanged: (page) => setState(() => _page = page),
                  itemBuilder: (context, index) => GestureDetector(
                    onTap: () => _zoom(pictures[index]),
                    child: AppNetworkImage(
                      url: pictures[index].url,
                      label: pictures[index].altText,
                    ),
                  ),
                ),
        ),
        if (pictures.length > 1)
          Padding(
            padding: const EdgeInsets.only(top: Space.sm),
            child: Semantics(
              label: 'Picture ${_page + 1} of ${pictures.length}',
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 0; i < pictures.length; i++)
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: i == _page ? 20 : 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: i == _page
                            ? context.colors.primary
                            : context.colors.outlineVariant,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

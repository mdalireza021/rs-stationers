import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../../catalog/domain/entities/picture.dart';

/// Swipeable pictures; tap to zoom. Follows the picture of the chosen option.
class ProductGallery extends StatefulWidget {
  const ProductGallery({super.key, required this.pictures, this.selectedId});

  final List<Picture> pictures;
  final int? selectedId;

  @override
  State<ProductGallery> createState() => _ProductGalleryState();
}

class _ProductGalleryState extends State<ProductGallery> {
  late var _page = _indexOf(widget.selectedId) ?? 0;
  late final _controller = PageController(initialPage: _page);

  int? _indexOf(int? id) {
    if (id == null) return null;
    final index = widget.pictures.indexWhere((p) => p.id == id);
    return index < 0 ? null : index;
  }

  @override
  void didUpdateWidget(ProductGallery oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedId == widget.selectedId) return;
    final index = _indexOf(widget.selectedId);
    if (index != null && _controller.hasClients) {
      _controller.animateToPage(
        index,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _zoom(Picture picture) {
    showDialog<void>(
      context: context,
      builder: (context) => Dialog.fullscreen(
        child: Scaffold(
          appBar: AppBar(leading: const CloseButton()),
          body: InteractiveViewer(
            maxScale: 5,
            child: Center(
              child: AppNetworkImage(
                url: picture.fullSizeImageUrl ?? picture.imageUrl,
                label: picture.alternateText,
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
                      url: pictures[index].imageUrl,
                      label: pictures[index].alternateText,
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

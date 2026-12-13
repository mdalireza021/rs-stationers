import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../domain/entities/product_details.dart';
import '../../../../core/l10n/l10n.dart';

/// Swipeable pictures with a counter and thumbnails; tap to zoom.
class ProductGallery extends StatefulWidget {
  const ProductGallery({super.key, required this.pictures});

  final List<ProductImage> pictures;

  @override
  State<ProductGallery> createState() => _ProductGalleryState();
}

class _ProductGalleryState extends State<ProductGallery> {
  var _page = 0;
  final _controller = PageController();

  static const _animation = Duration(milliseconds: 280);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _goTo(int page) => _controller.animateToPage(
    page,
    duration: _animation,
    curve: Curves.easeOutCubic,
  );

  Future<void> _zoom(int index) async {
    final page = await showDialog<int>(
      context: context,
      builder: (context) =>
          _ZoomView(pictures: widget.pictures, initialPage: index),
    );
    if (page != null && page != _page && mounted) _controller.jumpToPage(page);
  }

  @override
  Widget build(BuildContext context) {
    final pictures = widget.pictures;
    final radius = BorderRadius.circular(Corner.lg);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRRect(
          borderRadius: radius,
          child: ColoredBox(
            color: context.colors.surfaceContainerLow,
            child: AspectRatio(
              aspectRatio: 1,
              child: pictures.isEmpty
                  ? const AppNetworkImage(url: null)
                  : Stack(
                      fit: StackFit.expand,
                      children: [
                        PageView.builder(
                          controller: _controller,
                          itemCount: pictures.length,
                          onPageChanged: (page) => setState(() => _page = page),
                          itemBuilder: (context, index) => GestureDetector(
                            onTap: () => _zoom(index),
                            child: AppNetworkImage(
                              url: pictures[index].url,
                              label: pictures[index].altText,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        if (pictures.length > 1)
                          Positioned(
                            top: Space.md,
                            right: Space.md,
                            child: _Pill(
                              text: '${_page + 1} / ${pictures.length}',
                              semantics: context.tr(
                                StringKeys.productPictureOf,
                                {
                                  'current': _page + 1,
                                  'total': pictures.length,
                                },
                              ),
                            ),
                          ),
                        Positioned(
                          right: Space.md,
                          bottom: Space.md,
                          child: IgnorePointer(
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: context.colors.surface.withValues(
                                  alpha: 0.85,
                                ),
                                shape: BoxShape.circle,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(Space.sm),
                                child: Icon(
                                  Icons.zoom_out_map_rounded,
                                  size: 18,
                                  color: context.colors.onSurfaceVariant,
                                  semanticLabel: context.tr(
                                    StringKeys.productZoomHint,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
        if (pictures.length > 1) ...[
          const SizedBox(height: Space.md),
          SizedBox(
            height: 64,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: pictures.length,
              separatorBuilder: (_, _) => const SizedBox(width: Space.sm),
              itemBuilder: (context, index) => _Thumbnail(
                picture: pictures[index],
                index: index,
                selected: index == _page,
                onTap: () => _goTo(index),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _Thumbnail extends StatelessWidget {
  const _Thumbnail({
    required this.picture,
    required this.index,
    required this.selected,
    required this.onTap,
  });

  final ProductImage picture;
  final int index;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(Corner.md);
    return Semantics(
      button: true,
      selected: selected,
      label: context.tr(StringKeys.productShowPicture, {'number': index + 1}),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 64,
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          borderRadius: radius,
          border: Border.all(
            color: selected
                ? context.colors.primary
                : context.colors.outlineVariant,
            width: selected ? 2 : 1,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(Corner.md - 3),
          child: Material(
            color: context.colors.surfaceContainerLow,
            child: InkWell(
              onTap: onTap,
              child: Opacity(
                opacity: selected ? 1 : 0.7,
                child: ExcludeSemantics(
                  child: AppNetworkImage(url: picture.url),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({required this.text, required this.semantics});

  final String text;
  final String semantics;

  @override
  Widget build(BuildContext context) => Semantics(
    label: semantics,
    excludeSemantics: true,
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(99),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: Space.md,
          vertical: Space.xs,
        ),
        child: Text(
          text,
          style: context.texts.labelMedium?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ),
  );
}

/// Full-screen pictures: swipe between them and pinch to zoom. Pops with the
/// page it ends on.
class _ZoomView extends StatefulWidget {
  const _ZoomView({required this.pictures, required this.initialPage});

  final List<ProductImage> pictures;
  final int initialPage;

  @override
  State<_ZoomView> createState() => _ZoomViewState();
}

class _ZoomViewState extends State<_ZoomView> {
  late var _page = widget.initialPage;
  late final _controller = PageController(initialPage: widget.initialPage);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pictures = widget.pictures;
    return PopScope<int>(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) Navigator.of(context).pop(_page);
      },
      child: Dialog.fullscreen(
        child: Scaffold(
          appBar: AppBar(
            leading: CloseButton(
              onPressed: () => Navigator.of(context).pop(_page),
            ),
            title: pictures.length > 1
                ? Text(
                    context.tr(StringKeys.productPageOf, {
                      'current': _page + 1,
                      'total': pictures.length,
                    }),
                  )
                : null,
          ),
          body: PageView.builder(
            controller: _controller,
            itemCount: pictures.length,
            onPageChanged: (page) => setState(() => _page = page),
            itemBuilder: (context, index) => InteractiveViewer(
              maxScale: 5,
              child: Center(
                child: AppNetworkImage(
                  url: pictures[index].fullSizeUrl ?? pictures[index].url,
                  label: pictures[index].altText,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

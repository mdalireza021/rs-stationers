import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_tokens.dart';
import '../../../../core/widgets/app_network_image.dart';
import '../../domain/entities/home_slider.dart';

class HeroSlider extends StatefulWidget {
  const HeroSlider({super.key, required this.slider, required this.onTap});

  final HomeSlider slider;
  final void Function(Slide slide) onTap;

  @override
  State<HeroSlider> createState() => _HeroSliderState();
}

class _HeroSliderState extends State<HeroSlider> {
  final _controller = PageController();
  Timer? _timer;
  var _page = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _schedule();
  }

  @override
  void didUpdateWidget(HeroSlider oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.slider != widget.slider) _schedule();
  }

  void _schedule() {
    _timer?.cancel();
    final slider = widget.slider;
    // No moving content for people who turned animations off.
    if (!slider.autoPlay ||
        slider.sliders.length < 2 ||
        MediaQuery.disableAnimationsOf(context)) {
      return;
    }
    _timer = Timer.periodic(
      Duration(seconds: slider.autoPlayTimeout.clamp(2, 30)),
      (_) {
        if (!_controller.hasClients) return;
        _controller.animateToPage(
          (_page + 1) % slider.sliders.length,
          duration: const Duration(milliseconds: 450),
          curve: Curves.easeInOut,
        );
      },
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final slides = widget.slider.sliders;
    return Column(
      children: [
        AspectRatio(
          aspectRatio: 2,
          child: PageView.builder(
            controller: _controller,
            itemCount: slides.length,
            onPageChanged: (page) => setState(() => _page = page),
            itemBuilder: (context, index) {
              final slide = slides[index];
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: Space.lg),
                child: Semantics(
                  button: true,
                  label: slide.title,
                  child: GestureDetector(
                    onTap: () => widget.onTap(slide),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(Corner.lg),
                      child: AppNetworkImage(
                        url: slide.mobilePictureUrl ?? slide.pictureUrl,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        if (slides.length > 1)
          Padding(
            padding: const EdgeInsets.only(top: Space.sm),
            child: ExcludeSemantics(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 0; i < slides.length; i++)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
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

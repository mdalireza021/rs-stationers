import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/features/product/presentation/providers/product_providers.dart';

import '../support/fake_api.dart';
import '../support/fixtures.dart';

void main() {
  test('chooses the variant and its limits on the device', () async {
    final api = FakeApi((_, _) => FakeReply.ok(detailsJson()));
    final container = fakeContainer(api);
    addTearDown(container.dispose);
    final provider = productControllerProvider('canvas-sneaker');
    container.listen(provider, (_, _) {});
    ProductViewState state() => container.read(provider).value!;

    await container.read(provider.future);
    expect(state().variant!.variantId, 5001);
    expect(state().canBuy, isTrue);
    final controller = container.read(provider.notifier);
    controller.setQuantity(99);
    expect(state().quantity, 10);

    // No black XL exists, so the colour moves with the size.
    controller.select(1, 13);
    expect(state().variant!.variantId, 5002);
    expect(state().selected, {1: 13, 2: 22});
    expect(state().quantity, 3);

    // White M is sold out.
    controller.select(1, 11);
    expect(state().variant!.variantId, 5003);
    expect(state().canBuy, isFalse);
    expect(api.requests, hasLength(1));
  });
}

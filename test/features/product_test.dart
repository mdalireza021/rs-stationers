import 'package:flutter_test/flutter_test.dart';
import 'package:rs_stationers/features/product/presentation/providers/product_providers.dart';

import '../support/fake_api.dart';
import '../support/fixtures.dart';

void main() {
  test('reprices for the selection and limits the quantity', () async {
    var fail = false;
    final api = FakeApi((route, _) {
      if (route == 'GET /product/1001') return FakeReply.ok(detailsJson());
      return fail
          ? FakeReply.error(500, [])
          : FakeReply.ok(offerJson(price: 1550));
    });
    final container = fakeContainer(api);
    addTearDown(container.dispose);
    final provider = productControllerProvider(1001);
    container.listen(provider, (_, _) {});

    final first = await container.read(provider.future);
    expect(first.selected, {
      1: {11},
    });
    expect(first.canBuy, isTrue);

    final controller = container.read(provider.notifier);
    await controller.select(first.product.attributes.single, 13);

    expect(api.requests.last.data, {
      'Data': {
        'Attributes': [
          {
            'AttributeId': 1,
            'ValueIds': [13],
          },
        ],
      },
    });
    expect(container.read(provider).value!.offer.formattedPrice, 'tk 1550');

    controller.setQuantity(99);
    expect(container.read(provider).value!.quantity, 10);

    // A price that could not be refreshed must not be bought.
    fail = true;
    await controller.select(first.product.attributes.single, 11);
    expect(container.read(provider).value!.canBuy, isFalse);
  });
}

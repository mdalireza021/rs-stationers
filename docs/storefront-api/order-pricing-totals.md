# Order pricing and totals: storefront app

For the team building the storefront app (`rs_stationers`, Flutter). Base URL
`https://rs-stationers-api.vercel.app/api/v1`. Headers: `deviceId` always, `Token` when signed in.
Envelope: `{ Data, Message, ErrorList }`. All examples below are real responses from the running API
(guest/customer data trimmed to the pricing parts where long).

**The rule:** the server works out every amount. The app shows `Data.Totals` and never adds, subtracts or
rounds money itself.

## A. Architecture overview

One backend service, `OrderTotalsService`, works out an order's totals from the cart lines, the store's
free-delivery rule, the coupon, the delivery address (its district decides the delivery method and
charge) and the payment fee. Four places use it and return the same `Totals` object:

| Where                                   | Calls                                              |
| --------------------------------------- | -------------------------------------------------- |
| Shopping cart                           | `GET/PUT/DELETE/POST /shoppingcart...`             |
| Checkout summary and placing the order  | `POST /checkout/summary`, `POST /checkout/confirm` |
| Coupon apply, validate, read and remove | `/storefront/checkout/apply-coupon` and the others |
| Order details                           | `GET /order/{orderId}`, and the `confirm` response |

```
cart lines ──┐
store rules ─┤
coupon ──────┼──> OrderTotalsService ──> Totals  (cart, summary, coupon routes)
address ─────┤                              │
payment fee ─┘                              └─ saved with the order when it is placed
                                               GET /order/{id} returns that saved copy
```

- **Cart, summary and coupon routes** price today's products, today's coupon and today's delivery charge.
- **Placing an order** prices everything again on the server (prices, stock, coupon, delivery), ignores any
  amount the app sends except `ExpectedTotal` (a safety check, see below), and saves the result.
- **Order details** returns the saved copy. It never changes when prices, coupons or delivery charges
  change later.
- **Payment** (paid, refunded, due) is separate from `Totals`; the amount to pay is `Totals.grandTotal`.
- The store has one currency, **BDT**. `Totals.currency` is always present so a later currency needs no
  new field.

## B. Endpoints

All paths are under `/api/v1`. Cart and order calls need the `deviceId` header. Coupon, checkout
confirm and order calls need `Token` (checkout also lets a guest in when the store allows it).

| Purpose                       | Method and path                                     | `Totals` in `Data`            |
| ----------------------------- | --------------------------------------------------- | ----------------------------- |
| Get the cart                  | `GET /shoppingcart`                                 | `Data.Totals`                 |
| Add a line                    | `POST /shoppingcart/items`                          | none (add result only)        |
| Change a line quantity        | `PUT /shoppingcart/items/{itemId}`                  | `Data.Totals`                 |
| Remove a line                 | `DELETE /shoppingcart/items/{itemId}`               | `Data.Totals`                 |
| Empty the cart                | `DELETE /shoppingcart`                              | `Data.Totals`                 |
| Checkout summary              | `POST /checkout/summary`                            | `Data.Totals`                 |
| Delivery quote for an address | `POST /checkout/shipping-quote`                     | none (charge only, unchanged) |
| Place the order               | `POST /checkout/confirm` (`Idempotency-Key` header) | `Data.Totals`                 |
| Order details                 | `GET /order/{orderId}`                              | `Data.Totals`                 |
| Order list                    | `GET /order/history`                                | unchanged (`OrderTotal` only) |
| Apply a coupon                | `POST /storefront/checkout/apply-coupon`            | `Data.Totals` (coupon shape)  |
| Check a coupon, nothing saved | `POST /storefront/checkout/validate-coupon`         | `Data.Totals` (coupon shape)  |
| Applied coupon, checked again | `GET /storefront/checkout/coupon`                   | `Data.Totals` (coupon shape)  |
| Remove the coupon             | `DELETE /storefront/checkout/coupon`                | `Data.Totals` (coupon shape)  |

Adding a line (`POST /shoppingcart/items`) answers with its existing add result (`ProductId`, `Quantity`,
`TotalShoppingCartProducts`); read the cart again for totals, as before.

## C. Response examples

### Shopping cart: `GET /shoppingcart` (signed in, default address, coupon `EID10` applied)

```json
{
  "Data": {
    "Items": [
      {
        "Id": 2,
        "ProductId": 0,
        "VariantId": 1,
        "CatalogProductId": 1,
        "VariantTitle": null,
        "ProductName": "Premium Table Lamp",
        "ProductSeName": "p-1",
        "Sku": "SKU-1",
        "Picture": null,
        "AttributeInfo": "",
        "Attributes": [],
        "UnitPrice": 1250,
        "FormattedUnitPrice": "tk 1,250.00",
        "SubTotal": 2500,
        "FormattedSubTotal": "tk 2,500.00",
        "LineSubtotal": "2500.00",
        "LineDiscountTotal": "0.00",
        "LineTotal": "2500.00",
        "Quantity": 2,
        "OrderMinimumQuantity": 1,
        "OrderMaximumQuantity": 10000,
        "Warnings": []
      },
      {
        "Id": 3,
        "ProductId": 0,
        "VariantId": 2,
        "CatalogProductId": 2,
        "VariantTitle": null,
        "ProductName": "Gel Pen",
        "ProductSeName": "p-2",
        "Sku": "SKU-2",
        "Picture": null,
        "AttributeInfo": "",
        "Attributes": [],
        "UnitPrice": 100,
        "FormattedUnitPrice": "tk 100.00",
        "SubTotal": 100,
        "FormattedSubTotal": "tk 100.00",
        "LineSubtotal": "100.00",
        "LineDiscountTotal": "0.00",
        "LineTotal": "100.00",
        "Quantity": 1,
        "OrderMinimumQuantity": 1,
        "OrderMaximumQuantity": 10000,
        "Warnings": []
      }
    ],
    "Totals": {
      "currency": "BDT",
      "itemsSubtotal": "2600.00",
      "productDiscountTotal": "0.00",
      "couponDiscountTotal": "260.00",
      "itemsTotal": "2340.00",
      "shippingSubtotal": "60.00",
      "shippingDiscountTotal": "0.00",
      "shippingTotal": "60.00",
      "feeTotal": "0.00",
      "discountTotal": "260.00",
      "grandTotal": "2400.00",
      "isFinal": true
    },
    "SubTotal": 2600,
    "FormattedSubTotal": "tk 2,600.00",
    "TotalBeforeShipping": 2600,
    "FormattedTotalBeforeShipping": "tk 2,600.00",
    "OrderMinimumSubTotal": 0,
    "FormattedOrderMinimumSubTotal": null,
    "AmountToOrderMinimum": 0,
    "FormattedAmountToOrderMinimum": null,
    "FreeShippingOverAmount": null,
    "FormattedFreeShippingOverAmount": null,
    "AmountToFreeShipping": null,
    "FormattedAmountToFreeShipping": null,
    "IsFreeShipping": false,
    "TotalShoppingCartProducts": 3,
    "Warnings": [],
    "SignInRequiredToCheckOut": false,
    "IsCheckoutAllowed": true
  },
  "Message": "Request completed successfully",
  "ErrorList": [""]
}
```

A guest cart (no address yet) has the delivery amounts `null` and `isFinal: false`:

```json
{
  "currency": "BDT",
  "itemsSubtotal": "1250.00",
  "productDiscountTotal": "0.00",
  "couponDiscountTotal": "0.00",
  "itemsTotal": "1250.00",
  "shippingSubtotal": null,
  "shippingDiscountTotal": null,
  "shippingTotal": null,
  "feeTotal": "0.00",
  "discountTotal": null,
  "grandTotal": null,
  "isFinal": false
}
```

### Checkout summary: `POST /checkout/summary`

```json
{
  "Data": {
    "Items": [
      {
        "ProductId": 0,
        "VariantId": 1,
        "CatalogProductId": 1,
        "VariantTitle": null,
        "SelectedAttributes": [],
        "RegularPrice": 1250,
        "ProductName": "Premium Table Lamp",
        "ProductSeName": "p-1",
        "Sku": "SKU-1",
        "PictureUrl": null,
        "AttributeInfo": "",
        "Attributes": [],
        "Quantity": 2,
        "UnitPrice": 1250,
        "FormattedUnitPrice": "tk 1,250.00",
        "SubTotal": 2500,
        "FormattedSubTotal": "tk 2,500.00",
        "Discount": 0,
        "FormattedDiscount": "tk 0.00"
      },
      {
        "ProductId": 0,
        "VariantId": 2,
        "CatalogProductId": 2,
        "VariantTitle": null,
        "SelectedAttributes": [],
        "RegularPrice": 100,
        "ProductName": "Gel Pen",
        "ProductSeName": "p-2",
        "Sku": "SKU-2",
        "PictureUrl": null,
        "AttributeInfo": "",
        "Attributes": [],
        "Quantity": 1,
        "UnitPrice": 100,
        "FormattedUnitPrice": "tk 100.00",
        "SubTotal": 100,
        "FormattedSubTotal": "tk 100.00",
        "Discount": 0,
        "FormattedDiscount": "tk 0.00"
      }
    ],
    "ShippingAddress": {
      "AddressType": 1,
      "FullName": "Test Customer 1",
      "Email": null,
      "Phone": "+8801700000001",
      "CountryId": 19,
      "CountryName": "Bangladesh",
      "DistrictId": 14,
      "DistrictName": "Dhaka",
      "AreaId": 6,
      "AreaName": "Mirpur",
      "StreetAddress": "House 12, Road 5",
      "ZipPostalCode": "1216"
    },
    "BillingAddress": {
      "AddressType": 1,
      "FullName": "Test Customer 1",
      "Email": null,
      "Phone": "+8801700000001",
      "CountryId": 19,
      "CountryName": "Bangladesh",
      "DistrictId": 14,
      "DistrictName": "Dhaka",
      "AreaId": 6,
      "AreaName": "Mirpur",
      "StreetAddress": "House 12, Road 5",
      "ZipPostalCode": "1216"
    },
    "ShippingMethodId": 1,
    "ShippingMethodName": "Standard delivery",
    "IsFreeShipping": false,
    "PaymentMethod": "Payments.CashOnDelivery",
    "PaymentMethodName": "Cash on delivery",
    "CustomerNote": null,
    "Totals": {
      "currency": "BDT",
      "itemsSubtotal": "2600.00",
      "productDiscountTotal": "0.00",
      "couponDiscountTotal": "260.00",
      "itemsTotal": "2340.00",
      "shippingSubtotal": "60.00",
      "shippingDiscountTotal": "0.00",
      "shippingTotal": "60.00",
      "feeTotal": "0.00",
      "discountTotal": "260.00",
      "grandTotal": "2400.00",
      "isFinal": true
    },
    "SubTotal": 2600,
    "FormattedSubTotal": "tk 2,600.00",
    "SubTotalDiscount": 260,
    "FormattedSubTotalDiscount": "tk 260.00",
    "Shipping": 60,
    "FormattedShipping": "tk 60.00",
    "PaymentMethodAdditionalFee": 0,
    "FormattedPaymentMethodAdditionalFee": "tk 0.00",
    "Discount": 0,
    "FormattedDiscount": "tk 0.00",
    "OrderTotal": 2400,
    "FormattedOrderTotal": "tk 2,400.00",
    "Discounts": [
      {
        "Name": "Eid 10%",
        "CouponCode": "EID10",
        "Amount": 260,
        "FormattedAmount": "tk 260.00"
      }
    ],
    "ShippingQuote": "<signed quote token>",
    "ShippingQuoteExpiresAt": "2026-12-13T07:26:20.984Z"
  },
  "Message": "Request completed successfully",
  "ErrorList": [""]
}
```

### Apply a coupon: `POST /storefront/checkout/apply-coupon`

Body: `{ "Data": { "CouponCode": "EID10" } }`. The answer holds the updated totals and nothing else
about prices.

```json
{
  "Data": {
    "Applied": true,
    "CouponCode": "EID10",
    "CouponError": null,
    "Totals": {
      "currency": "BDT",
      "itemsSubtotal": "2600.00",
      "productDiscountTotal": "0.00",
      "couponDiscountTotal": "260.00",
      "itemsTotal": "2340.00",
      "shippingSubtotal": "60.00",
      "shippingDiscountTotal": "0.00",
      "shippingTotal": "60.00",
      "feeTotal": "0.00",
      "discountTotal": "260.00",
      "grandTotal": "2400.00",
      "isFinal": true
    }
  },
  "Message": "Request completed successfully",
  "ErrorList": [""]
}
```

### Remove the coupon: `DELETE /storefront/checkout/coupon`

```json
{
  "Data": {
    "Applied": false,
    "CouponCode": null,
    "CouponError": null,
    "Totals": {
      "currency": "BDT",
      "itemsSubtotal": "100.00",
      "productDiscountTotal": "0.00",
      "couponDiscountTotal": "0.00",
      "itemsTotal": "100.00",
      "shippingSubtotal": "60.00",
      "shippingDiscountTotal": "0.00",
      "shippingTotal": "60.00",
      "feeTotal": "0.00",
      "discountTotal": "0.00",
      "grandTotal": "160.00",
      "isFinal": true
    }
  },
  "Message": "Request completed successfully",
  "ErrorList": [""]
}
```

### Order details: `GET /order/{orderId}`

The placed order (`POST /checkout/confirm`) answers with the same object.

```json
{
  "Data": {
    "OrderId": 1,
    "CustomOrderNumber": "RS-000001",
    "CreatedOn": "2026-12-13T07:11:21.054Z",
    "OrderStatus": "Pending",
    "PaymentStatus": "Pending",
    "ShippingStatus": "NotYetShipped",
    "Status": "OrderPlaced",
    "StatusName": "Order Placed",
    "StatusHistory": [
      {
        "Status": "OrderPlaced",
        "StatusName": "Order Placed",
        "Date": "2026-12-13T07:11:21.054Z",
        "IsCompleted": true
      },
      {
        "Status": "Confirmed",
        "StatusName": "Confirmed",
        "Date": null,
        "IsCompleted": false
      },
      {
        "Status": "Processing",
        "StatusName": "Processing",
        "Date": null,
        "IsCompleted": false
      },
      {
        "Status": "Delivering",
        "StatusName": "Delivering",
        "Date": null,
        "IsCompleted": false
      },
      {
        "Status": "Delivered",
        "StatusName": "Delivered",
        "Date": null,
        "IsCompleted": false
      }
    ],
    "Items": [
      {
        "ProductId": 0,
        "VariantId": 1,
        "CatalogProductId": 1,
        "VariantTitle": null,
        "SelectedAttributes": [],
        "RegularPrice": 1250,
        "ProductName": "Premium Table Lamp",
        "ProductSeName": "p-1",
        "Sku": "SKU-1",
        "PictureUrl": null,
        "AttributeInfo": "",
        "Attributes": [],
        "Quantity": 2,
        "UnitPrice": 1250,
        "FormattedUnitPrice": "tk 1,250.00",
        "SubTotal": 2500,
        "FormattedSubTotal": "tk 2,500.00",
        "Discount": 0,
        "FormattedDiscount": "tk 0.00"
      },
      {
        "ProductId": 0,
        "VariantId": 2,
        "CatalogProductId": 2,
        "VariantTitle": null,
        "SelectedAttributes": [],
        "RegularPrice": 100,
        "ProductName": "Gel Pen",
        "ProductSeName": "p-2",
        "Sku": "SKU-2",
        "PictureUrl": null,
        "AttributeInfo": "",
        "Attributes": [],
        "Quantity": 1,
        "UnitPrice": 100,
        "FormattedUnitPrice": "tk 100.00",
        "SubTotal": 100,
        "FormattedSubTotal": "tk 100.00",
        "Discount": 0,
        "FormattedDiscount": "tk 0.00"
      }
    ],
    "ShippingAddress": {
      "AddressType": 1,
      "FullName": "Test Customer 1",
      "Email": null,
      "Phone": "+8801700000001",
      "CountryId": 19,
      "CountryName": "Bangladesh",
      "DistrictId": 14,
      "DistrictName": "Dhaka",
      "AreaId": 6,
      "AreaName": "Mirpur",
      "StreetAddress": "House 12, Road 5",
      "ZipPostalCode": "1216"
    },
    "BillingAddress": {
      "AddressType": 1,
      "FullName": "Test Customer 1",
      "Email": null,
      "Phone": "+8801700000001",
      "CountryId": 19,
      "CountryName": "Bangladesh",
      "DistrictId": 14,
      "DistrictName": "Dhaka",
      "AreaId": 6,
      "AreaName": "Mirpur",
      "StreetAddress": "House 12, Road 5",
      "ZipPostalCode": "1216"
    },
    "ShippingMethodName": "Standard delivery",
    "PaymentMethod": "Payments.CashOnDelivery",
    "PaymentMethodName": "Cash on delivery",
    "CustomerNote": null,
    "Notes": [],
    "IsCancellable": true,
    "IsInvoiceAvailable": true,
    "Totals": {
      "currency": "BDT",
      "itemsSubtotal": "2600.00",
      "productDiscountTotal": "0.00",
      "couponDiscountTotal": "260.00",
      "itemsTotal": "2340.00",
      "shippingSubtotal": "60.00",
      "shippingDiscountTotal": "0.00",
      "shippingTotal": "60.00",
      "feeTotal": "0.00",
      "discountTotal": "260.00",
      "grandTotal": "2400.00",
      "isFinal": true
    },
    "SubTotal": 2600,
    "FormattedSubTotal": "tk 2,600.00",
    "SubTotalDiscount": 260,
    "FormattedSubTotalDiscount": "tk 260.00",
    "Shipping": 60,
    "FormattedShipping": "tk 60.00",
    "PaymentMethodAdditionalFee": 0,
    "FormattedPaymentMethodAdditionalFee": "tk 0.00",
    "Discount": 0,
    "FormattedDiscount": "tk 0.00",
    "OrderTotal": 2400,
    "FormattedOrderTotal": "tk 2,400.00",
    "Discounts": [
      {
        "Name": "Eid 10%",
        "CouponCode": "EID10",
        "Amount": 260,
        "FormattedAmount": "tk 260.00"
      }
    ]
  },
  "Message": "Request completed successfully",
  "ErrorList": [""]
}
```

## D. `Totals` field reference

Every amount is a **string** with two decimals (`"2400.00"`), never a number.

| Field                   | Type           | Nullable | Meaning and source                                                                                    | Example     |
| ----------------------- | -------------- | -------- | ----------------------------------------------------------------------------------------------------- | ----------- |
| `currency`              | string         | no       | ISO code of every amount. Always `BDT` for now                                                        | `"BDT"`     |
| `itemsSubtotal`         | string         | no       | Sum of line subtotals (unit price at the time x quantity), before discounts                           | `"2600.00"` |
| `productDiscountTotal`  | string         | no       | The products' own discounts. The store has none now, so `"0.00"`                                      | `"0.00"`    |
| `couponDiscountTotal`   | string         | no       | What the coupon takes off the items. `"0.00"` with no coupon or a free-delivery coupon                | `"260.00"`  |
| `itemsTotal`            | string         | no       | `itemsSubtotal - productDiscountTotal - couponDiscountTotal`                                          | `"2340.00"` |
| `shippingSubtotal`      | string or null | yes      | Delivery charge of the address's district, before discounts. `null` while there is no address         | `"60.00"`   |
| `shippingDiscountTotal` | string or null | yes      | Taken off delivery: the store's free delivery or a free-delivery coupon. `null` as `shippingSubtotal` | `"0.00"`    |
| `shippingTotal`         | string or null | yes      | `shippingSubtotal - shippingDiscountTotal`                                                            | `"60.00"`   |
| `feeTotal`              | string         | no       | Fees: the cash-on-delivery fee when the store sets one (checkout and cart include it)                 | `"0.00"`    |
| `discountTotal`         | string or null | yes      | `productDiscountTotal + couponDiscountTotal + shippingDiscountTotal`. `null` while shipping is null   | `"260.00"`  |
| `grandTotal`            | string or null | yes      | What the customer pays: `itemsTotal + shippingTotal + feeTotal`. `null` while shipping is null        | `"2400.00"` |
| `isFinal`               | boolean        | no       | `false` while delivery is unknown, so the total is not final. Always `true` in an order               | `true`      |

There is no tax field: the store charges no tax.

## E. Calculation rules

The server uses exact whole-poisha arithmetic. A discount is never taken twice, never goes below what it
comes off, and no amount is negative.

| Amount            | Rule                                                                                                                                                                                                                                               |
| ----------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Items subtotal    | Each line: unit price x quantity. The order: sum of the lines                                                                                                                                                                                      |
| Product discount  | Own discounts of products. None exist now: `0.00`                                                                                                                                                                                                  |
| Coupon discount   | Percentage: `eligible subtotal x percent`, halves round up, capped by the coupon's maximum. Fixed amount: the amount, never more than the eligible subtotal. Coupons cover new-catalog (variant) lines; a cart with any other line takes no coupon |
| Items total       | `itemsSubtotal - productDiscountTotal - couponDiscountTotal`                                                                                                                                                                                       |
| Shipping subtotal | The charge of the one delivery method of the address's district                                                                                                                                                                                    |
| Shipping discount | Free delivery wins first: when every line ships free or `itemsSubtotal` reaches the store's amount, the whole charge is discounted. A free-delivery coupon takes what is left, so the two never add up to more than the charge                     |
| Shipping total    | `shippingSubtotal - shippingDiscountTotal`                                                                                                                                                                                                         |
| Discount total    | Product + coupon + shipping discounts                                                                                                                                                                                                              |
| Grand total       | `itemsTotal + shippingTotal + feeTotal`                                                                                                                                                                                                            |

Worked example (the cart above): lines `2 x 1250.00 + 1 x 100.00 = 2600.00`; coupon 10 percent takes
`260.00`; `itemsTotal = 2340.00`; Dhaka delivery `60.00`; fee `0.00`; `grandTotal = 2400.00`.

Free delivery example: `itemsSubtotal 450.50`, store free delivery from `300.00`: `shippingSubtotal "60.00"`,
`shippingDiscountTotal "60.00"`, `shippingTotal "0.00"`, `discountTotal "60.00"`, `grandTotal "450.50"`.

Line fields in the cart: each item has `LineSubtotal`, `LineDiscountTotal` and `LineTotal` (strings, `null`
when the line cannot be priced). They carry the product's own discount only. A coupon is not split over
lines, so with a coupon the lines add up to more than `itemsTotal`: show the coupon as its own row from
`couponDiscountTotal`.

## F. Flutter integration guide

**Model.** Keep money as `String`; parse to `Decimal` (package `decimal`) only to format. Never use
`double` to add amounts.

```dart
class OrderTotals {
  final String currency;
  final String itemsSubtotal;
  final String productDiscountTotal;
  final String couponDiscountTotal;
  final String itemsTotal;
  final String? shippingSubtotal;
  final String? shippingDiscountTotal;
  final String? shippingTotal;
  final String feeTotal;
  final String? discountTotal;
  final String? grandTotal;
  final bool isFinal;

  OrderTotals.fromJson(Map<String, dynamic> j)
      : currency = j['currency'],
        itemsSubtotal = j['itemsSubtotal'],
        productDiscountTotal = j['productDiscountTotal'],
        couponDiscountTotal = j['couponDiscountTotal'],
        itemsTotal = j['itemsTotal'],
        shippingSubtotal = j['shippingSubtotal'],
        shippingDiscountTotal = j['shippingDiscountTotal'],
        shippingTotal = j['shippingTotal'],
        feeTotal = j['feeTotal'],
        discountTotal = j['discountTotal'],
        grandTotal = j['grandTotal'],
        isFinal = j['isFinal'];
}
```

**Show the summary** (cart, checkout, order details use one widget):

| Row      | Show when                                                                                                       |
| -------- | --------------------------------------------------------------------------------------------------------------- |
| Subtotal | always: `itemsSubtotal`                                                                                         |
| Discount | `couponDiscountTotal` or `productDiscountTotal` is not `"0.00"`                                                 |
| Delivery | `shippingTotal` not null: the amount, or "Free" when it is `"0.00"` and `shippingDiscountTotal` is not `"0.00"` |
| Fee      | `feeTotal` is not `"0.00"`                                                                                      |
| Total    | `grandTotal` when not null                                                                                      |

**Null shipping and `isFinal == false`.** Delivery is not known yet (a guest, or no saved address). Show
"Delivery is calculated at checkout" in the delivery row, and show `itemsTotal` labelled "Subtotal" instead
of a total. Never treat `null` as free delivery. Do not enable "Place order" on a total you computed; the
checkout summary (with an address) is the final price.

**Refresh totals.** Replace the whole `Totals` with the one in the latest response:

- After a coupon change: read `Data.Totals` from `apply-coupon` or the coupon `DELETE`. Those routes
  answer with totals only; also update the coupon chip from `Applied`, `CouponCode` and `CouponError`.
- After an address change: call `POST /checkout/summary` with the new `ShippingAddressId` (or address). The
  cart shows the customer's default address; after changing it, read the cart again.
- After a shipping change: the district decides the method and charge, so a new address is the only way to
  change delivery. There is no method to pick.
- After a quantity change or removal: the cart route answers with the new `Totals`.

**Final totals and placing the order.** Send `ExpectedTotal` as the `Totals.grandTotal` of the summary the
customer saw (as a number). If the total changed (price, coupon or delivery), the server answers `409`
with the new summary in `Data` (including `Totals`): show it and let the customer confirm again.

**Order details** shows `Data.Totals` of `GET /order/{orderId}`, the copy saved when the order was placed.
It does not change when the shop later changes a price, a coupon or a delivery charge. Do not recompute it
and do not read the old `OrderTotal` for new screens.

**Format for display** from `currency` and the string, e.g. `tk 2,400.00` for BDT. This is formatting
only; the older `Formatted*` fields remain for older screens.

## G. Breaking changes and migration

Added (nothing is removed from the cart, summary or order responses):

| Response                                            | Change                                                                                               |
| --------------------------------------------------- | ---------------------------------------------------------------------------------------------------- |
| All cart responses (`/shoppingcart...`)             | Added `Data.Totals`; each item gained `LineSubtotal`, `LineDiscountTotal`, `LineTotal`               |
| `POST /checkout/summary`, 409 of `confirm` (`Data`) | Added `Data.Totals`                                                                                  |
| `POST /checkout/confirm`, `GET /order/{orderId}`    | Added `Data.Totals` (saved with the order)                                                           |
| Orders in general                                   | New columns `currency` and `order_shipping_discount`; older orders are filled from their own amounts |

**Breaking: the coupon routes.** `apply-coupon`, `validate-coupon`, `GET coupon` and `DELETE coupon` used to
return a price breakdown. They now return only:

```json
{
  "Applied": true,
  "CouponCode": "EID10",
  "CouponError": null,
  "Totals": { "...": "..." }
}
```

Removed from these four responses: `Name`, `Description`, `DiscountType`, `DiscountValue`, `ExpiresAt`,
`SubTotal`, `EligibleSubTotal`, `DiscountAmount`, `ShippingDiscount`, `ShippingCharge`, `ShippingPending`,
`TaxAmount`, `PaymentFee`, `PayableAmount` and `Items`. Use `Totals` instead:

| Old field               | New field                                              |
| ----------------------- | ------------------------------------------------------ |
| `SubTotal`              | `Totals.itemsSubtotal`                                 |
| `DiscountAmount`        | `Totals.couponDiscountTotal`                           |
| `ShippingDiscount`      | `Totals.shippingDiscountTotal`                         |
| `ShippingCharge`        | `Totals.shippingTotal`                                 |
| `ShippingPending: true` | `Totals.isFinal == false`                              |
| `PaymentFee`            | `Totals.feeTotal`                                      |
| `PayableAmount`         | `Totals.grandTotal` (`null` while delivery is unknown) |

The coupon name, type and expiry are in `GET /storefront/coupons/available`. A per-line coupon split is no
longer returned.

**Deprecated, still returned:** `SubTotal`, `TotalBeforeShipping` (cart), `SubTotal`, `SubTotalDiscount`,
`Shipping`, `PaymentMethodAdditionalFee`, `Discount`, `OrderTotal` and their `Formatted*` twins (summary,
order). Nullability: none changed. Note the cart's older `SubTotal` and `TotalBeforeShipping` do not include
the coupon; `Totals.itemsTotal` does. Show `Totals`.

**Behaviour:**

- The cart now includes the signed-in customer's saved coupon and default-address delivery in `Totals`. A
  coupon that no longer applies is left out of the cart totals without an error; checkout still answers
  with the coupon's error until the customer removes it (`DELETE /storefront/checkout/coupon`).
- `Totals.feeTotal` in the cart and the coupon routes uses the cash-on-delivery fee, the only payment
  method.

**Known limits** (unchanged by this work): an administrator's order edit keeps the placed coupon amount
and does not give back a free-delivery coupon when delivery is recalculated; the coupon applies only to
new-catalog products.

## H. Integration checklist

- [ ] Parse `Data.Totals` with `OrderTotals.fromJson`; keep amounts as strings.
- [ ] Cart screen reads `Totals` (not `SubTotal`, not `TotalBeforeShipping`).
- [ ] Delivery row handles `null` ("calculated at checkout") and `"0.00"` with a discount ("Free").
- [ ] Total row uses `grandTotal`; with `isFinal == false` show a subtotal, not a total.
- [ ] Coupon apply, validate and remove screens read `Applied`, `CouponCode`, `CouponError`, `Totals` only.
- [ ] Removed coupon fields (table in G) are no longer read.
- [ ] Checkout summary is requested again after an address or coupon change; `ExpectedTotal` is the last
      `grandTotal` shown.
- [ ] A `409` from `confirm` shows the new summary and asks again.
- [ ] Order details shows `Totals` from `GET /order/{orderId}`; no local recomputation anywhere.
- [ ] Money is formatted from `currency`; no `double` arithmetic on money.
- [ ] A shared widget renders the summary for cart, checkout and order details.

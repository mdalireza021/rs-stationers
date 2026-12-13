# Storefront app: what changed with the legacy catalog removal

The old catalog is gone. Everything uses variants. Full reference: [storefront-api/README.md](../storefront-api/README.md),
[developer-guide.md](../storefront-api/developer-guide.md) and `storefront-api/openapi-storefront.json`.

## Removed routes and what replaces them

| Removed                                           | Use instead                                                                                                            |
| ------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------- |
| `GET /catalog/categories`                         | `GET /storefront/categories`                                                                                           |
| `GET /catalog/category/{id}/products`             | `GET /storefront/categories/{slug}` and `.../{slug}/products`                                                          |
| `GET /catalog/manufacturers`, `.../{id}/products` | `GET /storefront/brands`; brand filter on `GET /storefront/products`                                                   |
| `GET /catalog/search?q=`                          | `GET /storefront/products?q=`                                                                                          |
| `GET /product/{productId}`                        | `GET /storefront/products/{slug}`                                                                                      |
| `POST /product/{productId}/attributechange`       | `POST /storefront/variants/check`                                                                                      |
| `GET /home/featuredproducts`                      | `GET /storefront/collections/featured`                                                                                 |
| `GET /shoppingcart/products`                      | none: draw cards from the product list; use the cart for quantities                                                    |
| `PUT /shoppingcart/products/{productId}`          | `POST /shoppingcart/items` (add), `PUT /shoppingcart/items/{itemId}` (quantity), `DELETE /shoppingcart/items/{itemId}` |

## Cart and wishlist

- `POST /shoppingcart/items` and `POST /wishlist/items` body is only `{ "Data": { "VariantId": 5001, "Quantity": 2 } }`. `ProductId`, `Attributes` and any price field are refused (400).
- Cart and wishlist lines no longer have `ProductId` or `Attributes`. A line has `VariantId`, `CatalogProductId`, `VariantTitle`, `AttributeInfo`, `Sku`, `UnitPrice`, `Quantity`, `Warnings`. Show `AttributeInfo`.
- The wishlist now works on variants (before it held old products only). `POST /wishlist/items/{itemId}/movetocart` and `POST /shoppingcart/items/{itemId}/movetowishlist` are unchanged.
- Old carts and wishlists are deleted by the migration. Customers start empty.

## Orders

- Order item fields: `VariantId`, `CatalogProductId`, `VariantTitle`, `ProductName`, `Sku`, `AttributeInfo`, `SelectedAttributes`, `UnitPrice`, `RegularPrice`, `Quantity`, `Discount`, `SubTotal`. `ProductId` is gone.
- `POST /order/{orderId}/reorder` adds the order's variants to the cart again.
- Old orders are not kept after the database reset.

## Home

- Slides: a `Product` link carries the new catalog's code; `SeName` is the slug. Open the product with `GET /storefront/products/{slug}`.
- `GET /home/applandingsettings` cart and wishlist counts are unchanged.

# Multi-language: storefront API

For the storefront (Flutter) app team. It explains how the app learns which languages exist, how it
asks for content in one, and what comes back. The admin side is in
[MULTI_LANGUAGE_ADMIN_API_DOCUMENTATION.md](MULTI_LANGUAGE_ADMIN_API_DOCUMENTATION.md). General app
setup (headers, envelope, errors) is in [storefront-api/developer-guide.md](storefront-api/developer-guide.md).
The examples below are real responses.

## 1. The short version

1. On launch call `GET /storefront/languages`. It lists the **active** languages and which is the default.
2. Show the language picker from that list; keep the customer's choice (section 6).
3. On **every** request, send `Accept-Language: <code>` (for example `bn`).
4. Product, category, brand, topic, home slide and widget zone text now comes back in that language,
   and anything not translated comes back in the default language. Field names, types and shapes do
   not change.
5. Load the app's fixed labels with `GET /storefront/language-resources` in the same language.

A request **without** `Accept-Language` is answered exactly as it was before this feature, in the
default language. Nothing in the app breaks if it does nothing.

## 2. Available languages: `GET /storefront/languages`

Open to guests and signed-in customers. Needs the `deviceId` header. Returns only **active**
languages, in the order the shop owner set.

```json
{
  "Data": {
    "Languages": [
      {
        "Id": 2,
        "Name": "English",
        "NativeName": "English",
        "Code": "en",
        "Locale": "en-US",
        "FlagImageFileName": "en.png",
        "IsRtl": false,
        "IsDefault": true
      },
      {
        "Id": 3,
        "Name": "Bengali",
        "NativeName": "বাংলা",
        "Code": "bn",
        "Locale": "bn-BD",
        "FlagImageFileName": "bn.png",
        "IsRtl": false,
        "IsDefault": false
      }
    ],
    "DefaultLanguageId": 2,
    "CurrentLanguageId": 2
  },
  "Message": "Request completed successfully",
  "ErrorList": [""]
}
```

| Field               | Meaning                                                                                 |
| ------------------- | --------------------------------------------------------------------------------------- |
| `Id`                | Same id the admin app shows and `LanguageNavSelector` uses                              |
| `Code`              | What to send in `Accept-Language`. Lower case, e.g. `bn`, `pt-br`                       |
| `NativeName`        | Show this in the picker: people recognise their own language                            |
| `Locale`            | Culture for formatting dates and numbers, e.g. `bn-BD`                                  |
| `FlagImageFileName` | A file name or `null`. The app resolves it to an asset; it is not a URL                 |
| `IsRtl`             | Whether the language is written right to left (section 7)                               |
| `IsDefault`         | The language used when none is asked for                                                |
| `CurrentLanguageId` | The language **this request** was answered in: from `Accept-Language`, else the default |

The list is also in `GET /home/applandingsettings` under `LanguageNavSelector.AvailableLanguages`
(only `Name`, `FlagImageFileName` and `Id` per language, as before). Prefer `/storefront/languages`
for the picker, because it has the `Code`.

## 3. Choosing the language: `Accept-Language`

Send the standard header on every request that shows text:

```
Accept-Language: bn
```

How the server reads it:

- It takes the language tags in the header, best first (`q` weights are honoured), and uses the first
  one that matches an **active** language: `bn-BD` matches `bn`; `pt` matches an active `pt-br`.
- `Accept-Language: bn-BD,bn;q=0.9,en;q=0.5` is therefore fine.
- If nothing matches (unknown code, a language that was switched off, `*`, a malformed value) the
  **default language** is used. **The request never fails because of this header.**
- Every localized response carries `Content-Language: <code>` naming the language actually served,
  and `Vary: Accept-Language`. When you asked for `fr` and got `Content-Language: en`, fall back to
  the default in the UI too.
- Without the header the response has no `Content-Language` and is in the default language.

Set the header once in the HTTP client's interceptor (for Dio, `options.headers['Accept-Language']`),
next to `deviceId` and `Token`. It is harmless on routes that ignore it.

## 4. What is localized

Routes that honour `Accept-Language`:

| Route                                                                       | Text that is translated                                                      |
| --------------------------------------------------------------------------- | ---------------------------------------------------------------------------- |
| `GET /storefront/products`, `/collections/*`, `/categories/{slug}/products` | Product `Name`, `Brand.Name`                                                 |
| `GET /storefront/products/{slug}`                                           | `Name`, `ShortDescription`, `Description`, `Brand.Name`, `Breadcrumb[].Name` |
| `GET /storefront/products/{slug}/related`                                   | `Name`, `Brand.Name`                                                         |
| `GET /storefront/categories`, `/categories/{slug}`                          | `Name`, `Description` (also in children and breadcrumb)                      |
| `GET /storefront/brands`, `/filters`                                        | Brand `Name`                                                                 |
| `GET /storefront/widget-zones`, `/widget-zones/{systemName}/products`       | Zone `Name`, `Description`; product text as above                            |
| `GET /home/sliders`                                                         | Slide `Title`                                                                |
| `GET /topics`, `/topics/{systemName}`, `/topics/sename/{seName}`            | `Title`, `Body`                                                              |
| `GET /home/applandingsettings`                                              | Language selector and `Rtl` for the current language                         |
| `GET /storefront/languages`, `/storefront/language-resources`               | The language list, the app's labels                                          |

Not localized yet (they answer in the default language whatever the header says): the cart, checkout
and order screens and their product lines, variant attribute and option names, specifications, SEO
`Meta*` text, `GET /home/featuredproducts`, and the older `/catalog/*` and `/product/*` routes.
Prices, currency and numbers are never translated.

## 5. Localized responses

Same product list, asked twice. Default language (no header, or `en`):

```json
{
  "ProductId": 1,
  "Name": "Ball pen",
  "Slug": "ball-pen",
  "Brand": { "BrandId": 1, "Name": "Acme", "Slug": "acme", "ImageUrl": null },
  "Price": "10.00"
}
```

With `Accept-Language: bn` (Bengali has a translation of the product's name):

```json
{
  "ProductId": 1,
  "Name": "বল কলম",
  "Slug": "ball-pen",
  "Brand": { "BrandId": 1, "Name": "Acme", "Slug": "acme", "ImageUrl": null },
  "Price": "10.00"
}
```

(Only the changed fields and a few neighbours are shown; every other field is exactly as before.) The
response header is `Content-Language: bn`.

Product page with `Accept-Language: bn-BD,bn;q=0.9,en;q=0.5`, where the name and short description
are translated but the long description is not:

```json
{
  "ProductId": 1,
  "Name": "বল কলম",
  "Slug": "ball-pen",
  "ShortDescription": "নীল কালি",
  "Description": "A smooth ball pen",
  "Brand": { "BrandId": 1, "Name": "Acme", "Slug": "acme", "ImageUrl": null },
  "Breadcrumb": [{ "CategoryId": 1, "Name": "Pens", "Slug": "pens" }]
}
```

`Slug`, ids, prices and every other non-text field are the same in every language, so links, cart
lines and deep links keep working when the customer switches language. Always use `Slug` and ids,
never the translated name, to identify things.

### Labels: `GET /storefront/language-resources`

With `Accept-Language: bn`:

```json
{
  "Data": {
    "LanguageCode": "bn",
    "IsRtl": false,
    "Resources": {
      "cart.checkout": "চেক আউট",
      "cart.empty": "আপনার কার্ট খালি",
      "home.welcome": "স্বাগতম"
    }
  },
  "Message": "Request completed successfully",
  "ErrorList": [""]
}
```

`Resources` is every label of the language; a key the language has not translated carries the default
language's text, so the app can show any key it knows without a null check. Keys are lower case words
joined by `.`. Without `Accept-Language` the default language's labels are returned. Cache the map
per language code (section 6) and refresh it at app start.

## 6. Default language and fallback

Order of preference, applied to every text separately:

1. The translation in the requested (active) language, if it exists and is not empty.
2. Otherwise the original text, which is the **default language's** text.

So a product with a Bengali name but no Bengali description returns the Bengali name and the
original description in one response (the product page in section 5). A language with nothing
translated yet returns the default language everywhere, and `Content-Language` still names the
requested language, because the language itself is active. For labels the same rule applies per key.

Other cases:

| Request                                             | Answer                                                 |
| --------------------------------------------------- | ------------------------------------------------------ |
| no `Accept-Language`                                | Default language, as before this feature               |
| `Accept-Language: en` (the default)                 | Default language, `Content-Language: en`               |
| `Accept-Language: fr` (not a language of the store) | Default language, `Content-Language: en`, **no error** |
| a language that the shop owner switched off         | Default language, `Content-Language: en`               |
| `Accept-Language: *`, empty, or garbage             | Default language                                       |

If the owner changes which language is the default, the originals served as fallback do not change
(the owner is warned in the admin app).

## 7. Persisting the customer's choice

- Store the chosen **`Code`** (e.g. `bn`), not the `Id`, in local storage (for example
  `SharedPreferences`). It is stable; ids are not shown to people.
- On start: read the saved code, call `GET /storefront/languages`, and check the code is still in
  the list. If not (the owner switched it off) drop back to the default and clear the saved value.
- First launch, nothing saved: use the device language if the list contains it, else `IsDefault`.
- Changing language: save it, update the HTTP client's `Accept-Language`, reload the labels, and
  refresh the visible screens. Product and category data for the old language must not be reused:
  clear any cache keyed only by URL, or key it by language code too. Responses are
  `Vary: Accept-Language`, so a standards-compliant HTTP cache already separates them.
- Do not send the customer's choice anywhere else; the server keeps no per-customer language.

## 8. Right-to-left (RTL)

- `IsRtl` on each language, and `Rtl` in `GET /home/applandingsettings` (true when the **current**
  language is right to left), tell the app which direction to lay out.
- Set the app `Directionality` from the current language, switching whole screens, not single
  widgets: back arrows, drawers, carousels, steppers and progress bars should mirror. Do not mirror
  logos, phone numbers, prices or images.
- Numbers stay as the server sends them (`"Price": "10.00"`, `"tk 1,450.00"`). Use `Locale` only to
  pick fonts and date formats.
- Mixed text: a product name in the default language shown in an RTL screen needs the platform's
  bidirectional handling; do not strip or reorder characters.
- Test with Arabic or Urdu once a right-to-left language exists. The store has none at the time of
  writing.

## 9. Backward compatibility

- No existing field was renamed, removed, made nullable, or given a new type. A request that does not
  send `Accept-Language` gets the same answer as before, in English.
- English stays `Id` 2 with `FlagImageFileName` `en.png`, as `LanguageNavSelector` always said.
- New routes only: `GET /storefront/languages` and `GET /storefront/language-resources`.
- New response headers on localized routes: `Content-Language` (only when the request sent
  `Accept-Language`) and `Vary: Accept-Language`. Existing clients ignore them.
- `GET /home/applandingsettings` now lists every active language (it used to list only English) and
  `CurrentLanguageId`, `Rtl` follow the request's language. With one active language the response
  is the one clients always received.
- Errors keep their `Data`/`Message`/`ErrorList` envelope; a bad language is never an error.

## 10. Errors

The two new routes use the storefront error envelope and can fail only like any storefront route:

| Status | When                                                            |
| ------ | --------------------------------------------------------------- |
| 400    | `deviceId` header missing or malformed                          |
| 401    | A `Token` was sent and is invalid or expired (go to guest mode) |

## 11. Integration checklist

- [ ] HTTP client sends `Accept-Language` with the saved language code on every call.
- [ ] Picker built from `GET /storefront/languages`, showing `NativeName`.
- [ ] Saved code validated against the list on every start.
- [ ] Labels loaded from `GET /storefront/language-resources` and cached per language.
- [ ] Caches keyed by language (or relying on `Vary: Accept-Language`).
- [ ] Screens use `Slug` and ids, never translated text, to identify things.
- [ ] Layout direction follows `IsRtl`; tested with a right-to-left language.
- [ ] `Content-Language` compared with the request: if different, the UI shows the language served.

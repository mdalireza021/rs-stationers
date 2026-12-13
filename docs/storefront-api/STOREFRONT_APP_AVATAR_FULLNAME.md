# Storefront app: avatar and FullName

Two changes to the customer profile. Full reference after deployment:
[storefront-api/customer.md](../storefront-api/customer.md) and `storefront-api/openapi-storefront.json`.

## FullName replaces FirstName and LastName (breaking)

`GET /customer/info`, `POST /customer/info`, `GET /customer/register` and `POST /customer/register`:

| Removed                                              | Use instead                                       |
| ---------------------------------------------------- | ------------------------------------------------- |
| `FirstName`, `FirstNameEnabled`, `FirstNameRequired` | `FullName`, `FullNameEnabled`, `FullNameRequired` |
| `LastName`, `LastNameEnabled`, `LastNameRequired`    | (same: one field)                                 |

- `FullName` is required, at most 200 characters. Existing customers: `FullName` is their old first and last name joined by a space.
- Sending `FirstName` or `LastName` is a 400 (`Data.property FirstName should not exist`). Release the app together with the deployment, or the old app cannot register or save its profile.
- Address names (`/customer/addresses`) already use `FullName`: unchanged.

## Avatar

- `GET /home/applandingsettings` returns `AllowCustomersToUploadAvatars` from the admin setting `allowCustomersToUploadAvatars` (default `false`) and `AvatarMaximumSizeBytes` (20000, now enforced). Show the upload, change and remove controls only when it is `true`.
- `GET /customer/info` returns `AvatarUrl` (null without an avatar). It is read-only: ignored when sent with the profile, and optional in `POST /customer/info` and `POST /customer/register`.
- `POST /customer/avatar`: multipart field `file`, one JPEG, PNG, WebP or GIF picture of at most `AvatarMaximumSizeBytes`. Replaces the old avatar. Returns `{ Data: { AvatarUrl }, Message, ErrorList }`. 403 while uploads are not allowed, 413 when too large, 400 when the file is not a picture.
- `DELETE /customer/avatar`: removes it, returns `AvatarUrl` null. Allowed even when uploads are turned off, so a customer can always take their picture down.
- Compress and resize the picture in the app: 20000 bytes is about 20 KB.

## Emails

Password recovery and email-changed emails greet the customer by `FullName` ("Hi Jane Doe").

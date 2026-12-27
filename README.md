# Moselura Online Mall — seller & Android upgrade

This package is based on the downloaded working storefront. It adds a seller sign-in entry point, approval-gated seller dashboard, seller-owned product management, and admin Customers, Categories and Reports sections. Existing storefront, Supabase project URL/key, products, cart, checkout and existing admin sections are retained.

## Important Supabase step
Before seller product management can work, open the Supabase SQL Editor for the existing project and run `SUPABASE_SELLER_UPGRADE.sql`. This adds the nullable `seller_id` ownership column and seller RLS policies. Existing products are not deleted or changed. Review the SQL before running it.

## Android build
The GitHub Actions workflow is in `.github/workflows/android-apk.yml`. Commit the contents of this folder to the `main` branch of the intended repository, then run the workflow from GitHub Actions. The APK is produced as a workflow artifact; it is not included in this source ZIP.

## Notes
- Sellers sign in with the same Supabase Auth email/password used when applying.
- Pending/rejected sellers cannot access seller tools. Admin approval unlocks the seller dashboard.
- Seller-created products default to hidden pending admin review.
- Customer profile field names can vary by database; the Customers tab will show a clear database error if the current `mall_profiles` schema differs.
- No production APK build or live database migration has been run by preparing this ZIP.

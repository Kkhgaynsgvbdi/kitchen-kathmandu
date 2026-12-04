# Kitchen — Free QR Food Ordering Starter

A mobile-friendly QR ordering website for a restaurant. Customers scan a table QR code, browse the menu, place orders and call staff. Staff use `admin.html` on a phone to see live orders, hear a sound alert, update order status and manage menu items.

## Included
- Customer menu and cart (`index.html`)
- Table number read from QR URL (`?table=1`)
- Place order and Call Staff actions
- Staff dashboard (`admin.html`) with Supabase Realtime
- Sound alert after tapping **Enable sound**
- Add/edit/delete menu items (food can be added later)
- Print individual table QR codes
- Japanese yen display (¥)
- Supabase SQL schema and Row Level Security policies

## Free setup

1. Create a free project at https://supabase.com/.
2. Open **SQL Editor** in Supabase and run all of `supabase-schema.sql`.
3. In Supabase **Project Settings → API**, copy the Project URL and `anon` / publishable key.
4. Put those two values in `config.js`. Never use the `service_role` secret in browser code.
5. In Supabase **Authentication → Providers / Sign In**, enable Email and Password. Turn off public sign-ups.
6. In **Authentication → Users**, create your staff login user with email and password.
7. Upload this folder to a static host such as Netlify or GitHub Pages. Keep all files in the same folder.
8. Open `admin.html` on your phone, sign in, and tap **Enable sound** once. Allow browser notifications if prompted by your browser.
9. Create QR codes in the dashboard. Print them and place one on each table.

## Test
- Open the published `index.html?table=1` on a phone.
- Add a menu item in `admin.html` first (the menu starts empty).
- Place a test order and check the staff dashboard.
- Tap Call staff and check the staff-call section.

## Important notes
- Free tiers have usage limits and can change. A custom domain is optional and normally costs money; use the free host subdomain.
- The browser sound alert works while the admin dashboard is open and the phone/browser allows it. Background alerts when the phone is locked require a separate push-notification service and setup; this starter does not promise locked-screen alerts.
- QR codes are generated using a third-party QR image endpoint and require internet access when printed.
- This is a starter implementation, not a payment system. Guests are told to pay at the counter.
- Before real public use, have the database security policies and order validation reviewed. The browser client must only contain the Supabase anon/publishable key, never the service-role secret.

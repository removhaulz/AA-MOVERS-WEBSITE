# AA Movers LTD website – handover guide

| File | What it is |
|---|---|
| `index.html` | The website: services, areas (Slough & all London), how it works, booking form, contact |
| `admin.html` | Owner's bookings page (email + password login) |
| `config.js` | Phone, WhatsApp, email and the bookings-database settings |
| `supabase-setup.sql` | Creates the bookings database (run once) |
| `logo.svg`, `logo-icon.svg`, `favicon.svg`, `apple-touch-icon.png`, `thumb.png` | Logo and icons |

## How bookings work
- Customers fill in the booking form. Once the database is connected, requests are saved straight
  into it and appear on `admin.html`.
- Until the database is connected (or if saving ever fails), the customer gets buttons to send the
  same details by WhatsApp, email or text, so no booking is lost.
- On `admin.html` the owner can see every request, call or WhatsApp the customer, set the status
  (New, Quoted, Confirmed, Completed, Cancelled), add a quote and private notes, change the date,
  add phone bookings and download a CSV spreadsheet.

## 1. Bookings database (already connected)
The database is set up in Supabase (project **AA Movers LTD**, London region) and `config.js` is
already connected to it.

- **Owner login** for `admin.html`: `info@aamoversltd.co.uk` with the temporary password provided
  separately. Change it straight away with **Change password** at the top of the bookings page.
- In the Supabase dashboard, finish two settings: **Authentication → Sign In / Providers**, turn off
  **Allow new users to sign up**, and **Authentication → URL Configuration**, set **Site URL** to the
  live address so password-reset emails link to the right place.
- `supabase-setup.sql` is kept as a record of how the database was built, in case it ever needs rebuilding.

## 2. Put the site online (free)
Drag this folder onto https://app.netlify.com/drop, then add the domain (e.g. aamoversltd.co.uk)
under **Domain management**. Any static host works.

## Worth adding before launch
Prices or "from" prices, any insurance or accreditation details, and real photos of the team and van.

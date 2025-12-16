## UI & Flow Sanity Checklist (iPhone 16 Pro Max)

- **Cold launch**: Splash → Loading (progress to 100%) → Onboarding (first run only) → Auth.
- **Onboarding CTAs**: Login opens auth in login mode; Sign Up opens auth in signup mode; subsequent launches skip onboarding.
- **Auth**: Email/phone login and signup flows; error messaging; loading state on submit.
- **Tabs**: Home, Events, Tickets, Profile all accessible; state preserved.
- **Home/Events**: Fetch events on appear; search filters; tap card → Event Detail.
- **Event Detail**: Shows image, date, venue, description, ticket categories; Buy Tickets sheet appears only when tickets exist; error retry works.
- **Purchase**: Select category, quantity, payment method; loading state; error messaging; success dismisses; ticket appears in Tickets list.
- **Tickets**: List renders; tap → Ticket Detail with QR (API or fallback); ticket holder names visible; error handling.
- **Profile**: User info card; menu items render; logout returns to auth.
- **Offline/Error**: Toggle network off → network alert; API failures show retry alerts on Home/Events/Tickets/EventDetail/Purchase.
- **Visual match**: Fuchsia gradients/logo overlay on splash/loading; black onboarding with overlapping cards, fuchsia CTA, white secondary; typography consistent.


LEDGER LEAGUE — GITHUB + SUPABASE LIVE DASHBOARD
Built with HTML, CSS and JavaScript. GitHub Pages hosts the website; Supabase stores shared competition data and sends live updates. No PHP, Node.js or Firebase is used.

WHAT IS INCLUDED
- Three rounds: Accounting Foundations, The Professional Edge and Expert Arena.
- 101 questions, including the corrected Round 1 and Round 2 options and logo questions.
- One question at a time with a 10-second timer.
- Admin creates participants with display name and username.
- Shared round PINs (default 1111, 2222 and 3333).
- Admin unlocks later rounds after everyone completes the previous round.
- Live participant progress, round scores, total scores and time taken.
- Live scoreboard, CSV export, individual participant deletion and reset controls.
- Supabase Realtime sync across separate phones, tablets and computers.

PART 1 — CREATE YOUR SUPABASE DATABASE
1. Open https://supabase.com/ and sign in or create a free account.
2. Create a new project. Choose a project name and database password, then wait for setup to finish.
3. Open the project's SQL Editor.
4. Open the file supabase-setup.sql from this ZIP, copy all its contents and run it in the SQL Editor.
5. Open Project Settings > API (or Data API / API Keys, depending on the dashboard layout).
6. Copy the Project URL and the anon/public key. The key may be labelled publishable or anon public.
   IMPORTANT: Never copy or use the service_role or secret key in this website.

PART 2 — CONNECT THE WEBSITE
1. Open the folder ledger_league_static/assets.
2. Open cloud-config.js in a text editor.
3. Replace YOUR_SUPABASE_PROJECT_URL with your Supabase Project URL.
4. Replace YOUR_SUPABASE_ANON_PUBLIC_KEY with the anon/public (or publishable) key.
5. Save the file. Keep the quotes around both values.

Example format (use your own values):
window.LEDGER_CLOUD_CONFIG = {
  url: 'https://your-project-id.supabase.co',
  anonKey: 'your-anon-public-key'
};

PART 3 — UPLOAD TO GITHUB PAGES
1. Extract the ZIP.
2. Create a new GitHub repository, for example ledger-league.
3. Upload the CONTENTS of ledger_league_static to the repository root. Do not upload only the outer folder. index.html should be visible at the repository root.
4. Open repository Settings > Pages.
5. Under Build and deployment, choose Deploy from a branch.
6. Select branch main and folder /(root), then Save.
7. Wait for GitHub Pages to publish the site. Open the URL shown in Settings > Pages.
8. Test the site using two different devices or browser profiles.

PART 4 — RUN THE COMPETITION
1. Open the published website on the admin device and open Admin.
2. Admin passcode: 2468.
3. Add all participants before the event. Give each participant their username.
4. Change the three shared round PINs before the event if required.
5. Participants open the same published website on their own devices, enter their username and use the currently announced round PIN.
6. Keep the admin dashboard or live scoreboard open. Participant progress and scores are sent to Supabase and should appear on the admin device automatically.
7. Round 2 and Round 3 remain locked until all registered participants finish the previous round. Unlock them from the admin dashboard.

DEFAULT ACCESS DETAILS
Admin passcode: 2468
Round 1 shared PIN: 1111
Round 2 shared PIN: 2222
Round 3 shared PIN: 3333
Change these before the live event and distribute the round PIN only when that round is announced.

IMPORTANT SECURITY NOTE
This is a browser-only competition setup using a public Supabase anon/publishable key and public table policies so participants can sync without signing in. The competition state (participant names, usernames, PINs and scores) is readable and writable by anyone who knows the project endpoint. The admin passcode is also present in the browser code and is not strong security. Use this version for a low-risk college event with non-sensitive participant information only. Do not store phone numbers, email addresses, passwords or other sensitive data. A production-grade locked admin system needs server-side access control (for example Supabase Auth plus secure database policies or an Edge Function).

LIVE SYNC NOTES
- Internet access is required on every device.
- Keep the Supabase project active and do not delete the database table during the event.
- The site shows LIVE SYNC CONNECTED when the realtime channel is connected. If it shows Cloud setup required, check assets/cloud-config.js.
- If connection fails, check that the SQL setup ran successfully, the Project URL and anon/public key are correct, and the Supabase project is running.
- The app keeps a local browser copy as a temporary cache, but the shared Supabase record is the source used to initialize other devices.
- This simple event-state design is intended for a small college competition. Avoid simultaneous admin edits from multiple devices while participants are submitting answers.
- Export the CSV results periodically as a backup.

QUESTION OPTION CORRECTIONS
- Round 1, Question 32 option D: Bank reconciliation statement.
- Round 2, Question 64 option D: Transfer accumulated profits to the new partner.
- Rupee symbols in the question bank are restored.

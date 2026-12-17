# Latin & German Drills

Typed-answer drills for Latin (Psalter vocabulary from the Roman Breviary) and German.

**Latin:** Vocabulary · Declensions · Adjectives · Principal parts · Conjugations · Parsing
**Deutsch:** Vocabulary · Present tense · Verb forms · Articles & cases · Adjective endings · Verbs + prepositions · Prepositions · Translation

Every drill keeps a Missed list and resumes an unfinished round. With an account (Supabase, free), progress follows you to any device. Without one, it is saved in the browser.

**Translation** gives an English sentence or paragraph (levels A2 to C1) to type in German. Your version is shown beside the accepted German versions, with differing words marked, and you mark it right or wrong yourself. An exact match to an accepted version counts as right automatically.

## Files

| File | What it is |
|---|---|
| `index.html` | The whole app |
| `config.js` | Your Supabase project URL and public key (fill in, step 2) |
| `supabase-setup.sql` | Creates the progress table and its privacy rules (step 1) |

**Live site:** https://termspar.github.io/latin-german-drills/

The Supabase project `latin-german-drills` is already set up and `config.js` is filled in. The steps below are kept for reference, e.g. to set it up again elsewhere.

## 1. Set up the database (Supabase, about 5 minutes)

1. Make a free account at <https://supabase.com> and create a **New project**. Pick any name, set a database password, and choose a region near you.
2. When the project is ready, open **SQL Editor → New query**. Paste in all of `supabase-setup.sql` and press **Run**.
3. Open **Authentication → Sign In / Providers → Email**:
   - Leave **Email** sign-in enabled.
   - **Confirm email** decides whether new accounts must click a link in an email before signing in. For a personal app, turning it **off** is simplest.

## 2. Connect the app to the database

1. In Supabase, open **Project Settings → API** (or press **Connect** at the top of the project).
2. Copy two values:
   - the **Project URL**, which looks like `https://abcdefghijk.supabase.co`;
   - the **anon public** key (newer projects call it the **publishable** key).
3. Paste them into `config.js` between the quotation marks.

The public key is meant to be visible in a web page. The rules created by `supabase-setup.sql` let each signed-in account read and change only its own progress. **Never** put the `service_role` / secret key in this file.

## 3. Put it on GitHub Pages

1. On <https://github.com>, create a **New repository**, e.g. `latin-german-drills`. Make it **Public**, since GitHub Pages is free for public repositories.
2. In the new repository, choose **Add file → Upload files**. Drag in `index.html`, `config.js`, `supabase-setup.sql` and `README.md`, then **Commit changes**.
3. Open **Settings → Pages**. Under **Build and deployment**, choose **Deploy from a branch**, branch **main**, folder **/ (root)**, then **Save**.
4. After a minute or two the site is live at `https://YOUR-USERNAME.github.io/latin-german-drills/`.

## 4. Tell Supabase where the site lives

In Supabase, open **Authentication → URL Configuration**:

- Set **Site URL** to your GitHub Pages address from step 3.
- Add the same address under **Redirect URLs**.

This makes confirmation and password-reset emails link back to your site.

## Using it

- On first visit, sign in, create an account, or choose **Use without an account**.
- The bar under the title shows who is signed in and has **Sign out**.
- When you sign in, progress kept in the browser is kept, then merged with your account by whichever is newer.
- When you sign out, the browser copy is cleared so the next person starts fresh. Your account keeps everything.

## Changing words later

All word lists are inside `index.html` as `window.PSALTER_NOUNS`, `window.PSALTER_VERBS`, `window.PSALTER_ADJS`, `window.DE_NOUNS`, `window.DE_VERBS`, `window.DE_WORDS`, `window.DE_PREPS` and `window.DE_VPREPS`. Translation texts are in `window.DE_TRANS`: each row has a key (never change it), level, sentence/paragraph, topic, the English, a list of accepted German versions, and a short grammar note. Edit the file on GitHub (pencil icon) and commit. The site updates within a minute or two.

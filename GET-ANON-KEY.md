# How to Get Your Supabase Anon Key

## ⚠️ IMPORTANT: You're Using the Wrong Key!

The key you provided (`sb_secret_...`) is a **SECRET** key that should **NEVER** be used in browser/client-side code. It's for server-side use only.

You need the **`anon` `public`** key instead.

## Steps to Get the Correct Key:

1. **Go to your Supabase Dashboard:**
   - https://supabase.com/dashboard
   - Select your project

2. **Navigate to API Settings:**
   - Click **Settings** (gear icon) in the left sidebar
   - Click **API** in the settings menu

3. **Find the Anon Public Key:**
   - Under **"Project API keys"** section
   - Look for **`anon` `public`** key
   - It will be a **long JWT token** starting with `eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...`
   - It's safe to use in browser/client-side code

4. **Copy the anon public key** (the long token starting with `eyJ...`)

5. **Paste it here** and I'll update the file

## Key Differences:

- ❌ **Secret Key** (`sb_secret_...`) - Server-side only, NEVER in browser
- ✅ **Anon Public Key** (`eyJ...`) - Safe for client-side/browser use

## Security Note:

The anon key is safe to use in client-side code because:
- Row Level Security (RLS) policies control what it can do
- It can only perform operations allowed by your RLS policies
- It's designed for public/client-side use


# Quick Guide: Finding Your Anon Key

## Steps:

1. **You're already in Settings** ✅
2. **Click on "API Keys"** (it's right below "Data API" in the PROJECT SETTINGS section)
3. **Look for the `anon` `public` key** - it will be a long token starting with `eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...`
4. **Copy that entire token** and paste it here

## What You'll See:

On the API Keys page, you'll see:
- **`anon` `public`** - This is the one you need (long JWT token)
- **`service_role` `secret`** - DO NOT use this one (starts with `sb_secret_`)

The anon public key is safe to use in your browser code!


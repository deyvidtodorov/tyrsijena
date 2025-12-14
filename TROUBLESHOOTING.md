# Troubleshooting Guide

## Issue 1: FormData Error (FIXED)
✅ **Fixed** - The code was trying to use FormData without a form element. Now it collects data directly from inputs.

## Issue 2: Data Not Submitting to Supabase

### Check 1: Verify Your Anon Key Format
Your anon key should look like this (starts with `eyJ`):
```
eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im1qeWFoc2FiYndraGFidnJxeW9iIiwicm9sZSI6ImFub24iLCJpYXQiOjE3M...
```

**Current key format** (`sb_secret_...`) looks like a service role key or different key type.

**To get the correct anon key:**
1. Go to Supabase Dashboard
2. Settings → API
3. Under "Project API keys", find the **`anon` `public`** key
4. It should be a long JWT token starting with `eyJ`

### Check 2: Verify Database Table Exists
1. Go to Supabase Dashboard → Table Editor
2. Check if `responses` table exists
3. If not, run the SQL from `supabase-setup.md` Step 2

### Check 3: Check Browser Console
1. Open browser DevTools (F12)
2. Go to Console tab
3. Try submitting the form
4. Look for error messages

### Check 4: Verify RLS Policies
1. Go to Supabase Dashboard → Authentication → Policies
2. Make sure `responses` table has:
   - Policy allowing INSERT for public
   - Policy allowing SELECT (if you want to read data)

### Check 5: Test Supabase Connection
Open browser console and run:
```javascript
// Check if Supabase is loaded
console.log(typeof supabase);

// Check if client is initialized
console.log(supabaseClient);

// Test connection
supabaseClient.from('responses').select('count').then(console.log);
```

## Common Errors

### "Failed to construct 'FormData'"
✅ **Fixed** - This was happening because there's no `<form>` element. Code now collects data directly.

### "new row violates row-level security policy"
- Your RLS policy is blocking the insert
- Solution: Check RLS policies in Supabase dashboard

### "relation 'responses' does not exist"
- The table hasn't been created
- Solution: Run the SQL script from `supabase-setup.md`

### "Invalid API key"
- The anon key format is wrong
- Solution: Get the correct `anon public` key from Supabase dashboard

## Debug Steps

1. **Check localStorage:**
   ```javascript
   // In browser console
   JSON.parse(localStorage.getItem('david_tursi_jena_form_data'))
   ```

2. **Check what data is being prepared:**
   - Look for "Prepared data for submission:" in console
   - Verify all fields are present

3. **Check Supabase response:**
   - Look for "Supabase error:" in console
   - Check the error message details


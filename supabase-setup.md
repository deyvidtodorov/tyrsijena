# Supabase Setup Instructions

## Step 1: Create Supabase Project

1. Go to https://supabase.com
2. Sign up or log in
3. Click "New Project"
4. Fill in:
   - **Name**: `david-tursi-jena` (or your preferred name)
   - **Database Password**: (save this securely)
   - **Region**: Choose closest to you
5. Click "Create new project"
6. Wait for project to be created (2-3 minutes)

## Step 2: Create Database Table

Once your project is ready:

1. Go to **SQL Editor** in the left sidebar
2. Click **New Query**
3. Paste the following SQL:

```sql
-- Create the responses table
CREATE TABLE IF NOT EXISTS responses (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW()) NOT NULL,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW()) NOT NULL,
  
  -- Step 1: Personal Information
  age INTEGER,
  height INTEGER,
  body_type TEXT,
  
  -- Step 2: Lifestyle
  chalga TEXT,
  procedures TEXT,
  procedures_details TEXT,
  party_frequency TEXT,
  is_non_smoker BOOLEAN DEFAULT false,
  uses_drugs BOOLEAN DEFAULT false,
  
  -- Step 3: Status and Dreams
  relationship_status TEXT,
  kids_count INTEGER DEFAULT 0,
  last_relationship_ended TEXT,
  family_plans TEXT,
  
  -- Step 4: Interests and Influence
  loves_animals TEXT,
  has_education TEXT,
  is_influencer TEXT,
  
  -- Step 5: Your Energy
  is_artistic BOOLEAN DEFAULT false,
  loves_romantic_music BOOLEAN DEFAULT false,
  is_blonde BOOLEAN DEFAULT false,
  plays_belot BOOLEAN DEFAULT false,
  social_media_url TEXT
);

-- Create updated_at trigger
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = TIMEZONE('utc', NOW());
    RETURN NEW;
END;
$$ language 'plpgsql';

CREATE TRIGGER update_responses_updated_at BEFORE UPDATE
    ON responses FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- Enable Row Level Security (optional, for public access)
ALTER TABLE responses ENABLE ROW LEVEL SECURITY;

-- Create policy to allow inserts (public access)
CREATE POLICY "Allow public inserts" ON responses
    FOR INSERT
    WITH CHECK (true);

-- Create policy to allow reads (optional - remove if you don't want public reads)
CREATE POLICY "Allow public reads" ON responses
    FOR SELECT
    USING (true);
```

4. Click **Run** (or press Ctrl+Enter)
5. Verify the table was created by going to **Table Editor** → you should see `responses` table

## Step 3: Get API Credentials

1. Go to **Settings** (gear icon) → **API**
2. Copy the following:
   - **Project URL** (looks like: `https://xxxxx.supabase.co`)
   - **anon/public key** (under "Project API keys")

## Step 4: Add Credentials to Website

**Edit the existing file `supabase-submit.js`** (it's already created in your project - no need to create a new file).

1. Open `supabase-submit.js` in your code editor
2. Find lines 5-6 at the top of the file:
   ```javascript
   const SUPABASE_URL = 'YOUR_SUPABASE_PROJECT_URL';
   const SUPABASE_ANON_KEY = 'YOUR_SUPABASE_ANON_KEY';
   ```
3. Replace the placeholder values with your actual credentials from Step 3:
   ```javascript
   const SUPABASE_URL = 'https://your-project-id.supabase.co';  // Your Project URL
   const SUPABASE_ANON_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...';  // Your anon key
   ```

**That's it!** The file is already included in `code6.html`, so no additional setup is needed.

**IMPORTANT**: For production, use environment variables or a backend to protect your keys. The anon key is safe for client-side use with Row Level Security enabled.

## Step 5: Test Connection

The JavaScript files will handle the connection. Test by submitting the form on the final page.

## Security Notes

- The `anon` key is safe to use in client-side code
- Row Level Security (RLS) is enabled
- Only INSERT and SELECT operations are allowed for public
- For production, consider adding authentication or restricting access


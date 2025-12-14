-- ============================================
-- COMPLETE SUPABASE TABLE SETUP
-- Дейвид търси жена - All Pages (1-9)
-- ============================================
-- Run this entire script in Supabase SQL Editor
-- This will create the table with ALL columns from all pages

-- Drop existing table if you want to start fresh (OPTIONAL - comment out if you have existing data)
-- DROP TABLE IF EXISTS responses CASCADE;

-- Create the responses table with ALL columns
CREATE TABLE IF NOT EXISTS responses (
  -- Metadata (auto-generated)
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW()) NOT NULL,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT TIMEZONE('utc', NOW()) NOT NULL,
  
  -- ============================================
  -- PAGE 2: Personal Information (code2.html)
  -- ============================================
  age INTEGER,
  height INTEGER,
  body_type TEXT,
  
  -- ============================================
  -- PAGE 3: Lifestyle (code3.html)
  -- ============================================
  chalga TEXT,
  procedures TEXT,
  procedures_details TEXT,
  party_frequency TEXT,
  is_non_smoker BOOLEAN DEFAULT false,
  uses_drugs BOOLEAN DEFAULT false,
  
  -- ============================================
  -- PAGE 4: Status and Dreams (code4.html)
  -- ============================================
  relationship_status TEXT,
  kids_count INTEGER DEFAULT 0,
  last_relationship_ended TEXT,
  family_plans TEXT,
  
  -- ============================================
  -- PAGE 5: Interests and Influence (code5.html)
  -- ============================================
  loves_animals TEXT,
  has_education TEXT,
  is_influencer TEXT,
  
  -- ============================================
  -- PAGE 6: Your Energy (code6.html)
  -- ============================================
  is_artistic BOOLEAN DEFAULT false,
  loves_romantic_music BOOLEAN DEFAULT false,
  is_blonde BOOLEAN DEFAULT false,
  plays_belot BOOLEAN DEFAULT false,
  
  -- ============================================
  -- PAGE 7: Personality & Attitude (code7.html)
  -- ============================================
  heart_mind_balance INTEGER,        -- Slider: 0-100
  sarcasm_level INTEGER,              -- Slider: 1-10
  grammar_check TEXT,                 -- Radio: correct, wrong1, wrong2
  stress TEXT,                         -- Radio: panic, breathe, list, chocolate
  wyr TEXT,                            -- Radio: late_calm, early_stressed
  silence_feeling TEXT,                -- Radio: gold, awkward, boring
  
  -- ============================================
  -- PAGE 8: Deep Dive (code8.html)
  -- ============================================
  love_language TEXT,                  -- Radio: touch, gifts, words, acts
  values TEXT,                         -- Radio: stability, intensity, humor, freedom
  conflict TEXT,                       -- Radio: immediate, later, run
  deal_breaker TEXT,                   -- Textarea
  tradition TEXT,                      -- Radio: yes, no, mix
  loyalty_level INTEGER,               -- Slider: 1-10
  home_state TEXT,                     -- Radio: clean, messy, disaster
  active_hours TEXT,                   -- Radio: morning, night
  
  -- ============================================
  -- PAGE 9: Final Verdict (code9.html)
  -- ============================================
  activity TEXT,                       -- Radio: museum, nature, cinema, home
  media TEXT,                          -- Radio: books, movies
  mic_drop TEXT,                       -- Textarea: "The Mic Drop" section
  social_media_url TEXT                -- URL: Instagram/Facebook link
);

-- ============================================
-- CREATE UPDATED_AT TRIGGER
-- ============================================
-- This automatically updates the updated_at timestamp when a row is modified

CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = TIMEZONE('utc', NOW());
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Drop trigger if it exists, then create it
DROP TRIGGER IF EXISTS update_responses_updated_at ON responses;
CREATE TRIGGER update_responses_updated_at 
    BEFORE UPDATE ON responses 
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- ============================================
-- ENABLE ROW LEVEL SECURITY (RLS)
-- ============================================
-- This allows public access with proper policies

ALTER TABLE responses ENABLE ROW LEVEL SECURITY;

-- ============================================
-- CREATE RLS POLICIES
-- ============================================

-- Drop existing policies if they exist
DROP POLICY IF EXISTS "Allow public inserts" ON responses;
DROP POLICY IF EXISTS "Allow public reads" ON responses;

-- Policy: Allow anyone to INSERT (submit forms)
CREATE POLICY "Allow public inserts" ON responses
    FOR INSERT
    WITH CHECK (true);

-- Policy: Allow anyone to SELECT (read data)
-- Remove this if you don't want public read access
CREATE POLICY "Allow public reads" ON responses
    FOR SELECT
    USING (true);

-- ============================================
-- VERIFICATION QUERY
-- ============================================
-- Run this after the script to verify all columns were created:

-- SELECT 
--     column_name, 
--     data_type,
--     is_nullable,
--     column_default
-- FROM information_schema.columns 
-- WHERE table_name = 'responses' 
-- ORDER BY ordinal_position;

-- ============================================
-- DONE!
-- ============================================
-- Your table is now ready to receive form submissions
-- from all 9 pages of the website.


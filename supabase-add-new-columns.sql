-- Add new columns for pages 7, 8, and 9 to the responses table
-- Run this in your Supabase SQL Editor

-- ============================================
-- NEW FIELDS FROM CODE7.HTML (Step 6)
-- ============================================

-- Heart/Mind Balance slider (0-100)
ALTER TABLE responses 
ADD COLUMN IF NOT EXISTS heart_mind_balance INTEGER;

-- Sarcasm Level slider (1-10)
ALTER TABLE responses 
ADD COLUMN IF NOT EXISTS sarcasm_level INTEGER;

-- Grammar Check (radio: correct, wrong1, wrong2)
ALTER TABLE responses 
ADD COLUMN IF NOT EXISTS grammar_check TEXT;

-- Stress Response (radio: panic, breathe, list, chocolate)
ALTER TABLE responses 
ADD COLUMN IF NOT EXISTS stress TEXT;

-- Would You Rather (radio: late_calm, early_stressed)
ALTER TABLE responses 
ADD COLUMN IF NOT EXISTS wyr TEXT;

-- Silence Feeling (radio: gold, awkward, boring)
ALTER TABLE responses 
ADD COLUMN IF NOT EXISTS silence_feeling TEXT;

-- ============================================
-- NEW FIELDS FROM CODE8.HTML (Step 7)
-- ============================================

-- Love Language (radio: touch, gifts, words, acts)
ALTER TABLE responses 
ADD COLUMN IF NOT EXISTS love_language TEXT;

-- Values (radio: stability, intensity, humor, freedom)
ALTER TABLE responses 
ADD COLUMN IF NOT EXISTS values TEXT;

-- Conflict Resolution (radio: immediate, later, run)
ALTER TABLE responses 
ADD COLUMN IF NOT EXISTS conflict TEXT;

-- Deal Breaker (textarea)
ALTER TABLE responses 
ADD COLUMN IF NOT EXISTS deal_breaker TEXT;

-- Tradition (radio: yes, no, mix)
ALTER TABLE responses 
ADD COLUMN IF NOT EXISTS tradition TEXT;

-- Loyalty Level slider (1-10)
ALTER TABLE responses 
ADD COLUMN IF NOT EXISTS loyalty_level INTEGER;

-- Home State (radio: clean, messy, disaster)
ALTER TABLE responses 
ADD COLUMN IF NOT EXISTS home_state TEXT;

-- Active Hours (radio: morning, night)
ALTER TABLE responses 
ADD COLUMN IF NOT EXISTS active_hours TEXT;

-- ============================================
-- NEW FIELDS FROM CODE9.HTML (Step 8)
-- ============================================

-- Activity Preference (radio: museum, nature, cinema, home)
ALTER TABLE responses 
ADD COLUMN IF NOT EXISTS activity TEXT;

-- Media Preference (radio: books, movies)
ALTER TABLE responses 
ADD COLUMN IF NOT EXISTS media TEXT;

-- Mic Drop (textarea - "The Mic Drop" section)
ALTER TABLE responses 
ADD COLUMN IF NOT EXISTS mic_drop TEXT;

-- Social Media URL (already exists, but ensuring it's there)
ALTER TABLE responses 
ADD COLUMN IF NOT EXISTS social_media_url TEXT;

-- ============================================
-- VERIFICATION
-- ============================================
-- After running this script, verify the columns were added:
-- SELECT column_name, data_type 
-- FROM information_schema.columns 
-- WHERE table_name = 'responses' 
-- ORDER BY column_name;


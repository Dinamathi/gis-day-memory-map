-- ============================================================================
-- GIS DAY MEMORY MAP - SUPABASE SETUP
-- ============================================================================
-- Run this script in Supabase SQL Editor to set up the database
-- Follow the sections in order: STEP 1, STEP 2, STEP 3

-- ============================================================================
-- STEP 1: ENABLE ROW LEVEL SECURITY (RLS)
-- ============================================================================
-- Enables security policies and controls who can read/write data
-- Run this first during initial setup

ALTER TABLE public.memories ENABLE ROW LEVEL SECURITY;

GRANT USAGE ON SCHEMA public TO anon, authenticated;
GRANT SELECT, INSERT ON TABLE public.memories TO anon, authenticated;

DROP POLICY IF EXISTS "Anyone can view memories" ON public.memories;
CREATE POLICY "Anyone can view memories"
  ON public.memories
  FOR SELECT
  TO anon, authenticated
  USING (true);

DROP POLICY IF EXISTS "Anyone can add memories" ON public.memories;
CREATE POLICY "Anyone can add memories"
  ON public.memories
  FOR INSERT
  TO anon, authenticated
  WITH CHECK (true);

-- ============================================================================
-- STEP 2: ADD PHOTO SUPPORT
-- ============================================================================
-- Adds photo columns to memories table for the photo upload feature
-- Run this after STEP 1

ALTER TABLE public.memories
ADD COLUMN photo_data TEXT,
ADD COLUMN photo_approved BOOLEAN DEFAULT FALSE,
ADD COLUMN user_consents_sharing BOOLEAN DEFAULT FALSE,
ADD COLUMN approved_at TIMESTAMP WITH TIME ZONE;

-- Create index for performance
CREATE INDEX IF NOT EXISTS idx_memories_photo_approved ON public.memories(photo_approved);

-- ============================================================================
-- STEP 3: BACKUP & DATA MANAGEMENT (OPTIONAL)
-- ============================================================================
-- Use these queries for data backup and clearing
-- Only run when needed for data management

-- 3A: CREATE BACKUP OF EXISTING DATA
-- CREATE TABLE memories_backup AS SELECT * FROM memories;

-- 3B: CLEAR ALL RECORDS (keeps table structure)
-- DELETE FROM memories;

-- 3C: RESTORE FROM BACKUP
-- INSERT INTO memories SELECT * FROM memories_backup;

-- 3D: DELETE BACKUP TABLE (when no longer needed)
-- DROP TABLE memories_backup;

-- ============================================================================
-- VERIFICATION QUERIES
-- ============================================================================
-- Run these to verify setup was successful

-- Check table exists and has correct columns
-- SELECT * FROM public.memories LIMIT 1;

-- Check RLS is enabled
-- SELECT schemaname, tablename, rowsecurity FROM pg_tables 
-- WHERE tablename = 'memories';

-- Check policies are set
-- SELECT * FROM pg_policies WHERE tablename = 'memories';

-- Count total records
-- SELECT COUNT(*) FROM memories;

-- ============================================================================
-- NOTES
-- ============================================================================
-- - All columns are optional/nullable (backward compatible)
-- - Existing data is NOT affected by these changes
-- - Photos can be added anytime after STEP 2
-- - For security: users need explicit consent before photo sharing
-- - Photos are auto-approved and display immediately

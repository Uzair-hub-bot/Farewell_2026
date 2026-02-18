-- ============================================
-- FAREWELL CLASS OF 2025 — Supabase Schema
-- Run this in your Supabase SQL Editor
-- ============================================

-- Enable UUID extension
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";

-- ── STUDENTS TABLE ──
CREATE TABLE students (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  roll_no TEXT NOT NULL,
  name TEXT NOT NULL,
  age TEXT,
  father_name TEXT,
  address TEXT,
  phone TEXT,
  weight TEXT,
  career_goal TEXT,
  marks_obtained INTEGER,
  marks_total INTEGER DEFAULT 1000,
  fav_teacher TEXT,
  avatar_url TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ── TEACHERS TABLE ──
CREATE TABLE teachers (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  name TEXT NOT NULL,
  subject TEXT,
  degree TEXT,
  father_name TEXT,
  address TEXT,
  experience TEXT,
  quote TEXT,
  photo1_url TEXT,
  photo2_url TEXT,
  photo3_url TEXT,
  photo4_url TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ── VIDEOS TABLE ──
CREATE TABLE videos (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  title TEXT NOT NULL,
  subtitle TEXT,
  youtube_url TEXT,
  thumbnail_url TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ── SCHOOL PHOTOS TABLE ──
CREATE TABLE school_photos (
  id UUID PRIMARY KEY DEFAULT uuid_generate_v4(),
  slot_index INTEGER UNIQUE NOT NULL,
  label TEXT,
  photo_url TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ── STORAGE BUCKETS ──
-- Run these to create storage buckets for images
INSERT INTO storage.buckets (id, name, public) VALUES ('avatars', 'avatars', true);
INSERT INTO storage.buckets (id, name, public) VALUES ('teacher-photos', 'teacher-photos', true);
INSERT INTO storage.buckets (id, name, public) VALUES ('school-photos', 'school-photos', true);

-- ── STORAGE POLICIES (allow public read, authenticated upload) ──
CREATE POLICY "Public read avatars" ON storage.objects FOR SELECT USING (bucket_id = 'avatars');
CREATE POLICY "Public upload avatars" ON storage.objects FOR INSERT WITH CHECK (bucket_id = 'avatars');
CREATE POLICY "Public update avatars" ON storage.objects FOR UPDATE USING (bucket_id = 'avatars');

CREATE POLICY "Public read teacher-photos" ON storage.objects FOR SELECT USING (bucket_id = 'teacher-photos');
CREATE POLICY "Public upload teacher-photos" ON storage.objects FOR INSERT WITH CHECK (bucket_id = 'teacher-photos');
CREATE POLICY "Public update teacher-photos" ON storage.objects FOR UPDATE USING (bucket_id = 'teacher-photos');

CREATE POLICY "Public read school-photos" ON storage.objects FOR SELECT USING (bucket_id = 'school-photos');
CREATE POLICY "Public upload school-photos" ON storage.objects FOR INSERT WITH CHECK (bucket_id = 'school-photos');
CREATE POLICY "Public update school-photos" ON storage.objects FOR UPDATE USING (bucket_id = 'school-photos');

-- ── ROW LEVEL SECURITY ──
ALTER TABLE students ENABLE ROW LEVEL SECURITY;
ALTER TABLE teachers ENABLE ROW LEVEL SECURITY;
ALTER TABLE videos ENABLE ROW LEVEL SECURITY;
ALTER TABLE school_photos ENABLE ROW LEVEL SECURITY;

-- Allow public read + write (for demo; lock down later as needed)
CREATE POLICY "Public access students" ON students FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Public access teachers" ON teachers FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Public access videos" ON videos FOR ALL USING (true) WITH CHECK (true);
CREATE POLICY "Public access school_photos" ON school_photos FOR ALL USING (true) WITH CHECK (true);

-- ── SEED SAMPLE DATA (optional) ──
INSERT INTO students (roll_no, name, age, father_name, address, phone, weight, career_goal, marks_obtained, fav_teacher)
VALUES
  ('001', 'Student Name 1', '18 years', 'Father Name', 'City, Country', '+XX XXX XXXX', '60 kg', 'Engineer', 850, 'Teacher Name'),
  ('002', 'Student Name 2', '17 years', 'Father Name', 'City, Country', '+XX XXX XXXX', '52 kg', 'Architect', 920, 'Teacher Name'),
  ('003', 'Student Name 3', '18 years', 'Father Name', 'City, Country', '+XX XXX XXXX', '70 kg', 'Doctor', 780, 'Teacher Name');

INSERT INTO teachers (name, subject, degree, father_name, address, experience, quote)
VALUES
  ('Teacher Name 1', 'Mathematics & Statistics', 'M.Sc Mathematics', 'Father Name', 'City, Country', '12 Years', 'Watching this class grow has been the greatest reward of my teaching career.'),
  ('Teacher Name 2', 'Physics & Chemistry', 'M.Sc Physics', 'Father Name', 'City, Country', '18 Years', 'Every experiment you ran in my lab taught you something beyond science.');

INSERT INTO videos (title, subtitle, youtube_url)
VALUES
  ('Farewell Ceremony 2025', 'Full event recording', 'https://www.youtube.com/embed/dQw4w9WgXcQ'),
  ('Class Memories Montage', 'Best moments 2020–2025', 'https://www.youtube.com/embed/dQw4w9WgXcQ');

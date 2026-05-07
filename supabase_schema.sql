-- Supabase Schema for Reigners Global Assembly

-- 1. Programs Table
CREATE TABLE public.programs (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    program_type VARCHAR(100) DEFAULT 'Upcoming',
    image_url TEXT,
    program_date VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 2. Gallery Table
CREATE TABLE public.gallery (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    title VARCHAR(255),
    image_url TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 3. Sermons Table
CREATE TABLE public.sermons (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    media_url TEXT NOT NULL,
    media_type VARCHAR(50) CHECK (media_type IN ('audio', 'video')),
    speaker VARCHAR(255),
    sermon_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 4. Testimonials Table
CREATE TABLE public.testimonials (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    author_name VARCHAR(255) NOT NULL,
    content TEXT NOT NULL,
    is_approved BOOLEAN DEFAULT false,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 5. Academy Enrollments Table
CREATE TABLE public.academy_enrollments (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    course_name VARCHAR(255) NOT NULL,
    full_name VARCHAR(255) NOT NULL,
    phone_number VARCHAR(100),
    email VARCHAR(255) NOT NULL,
    payment_status VARCHAR(50) DEFAULT 'pending',
    amount NUMERIC(10, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- -----------------------------------------------------------------------------
-- Enable Row Level Security (RLS)
-- -----------------------------------------------------------------------------
ALTER TABLE public.programs ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.gallery ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.sermons ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.testimonials ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.academy_enrollments ENABLE ROW LEVEL SECURITY;

-- -----------------------------------------------------------------------------
-- Create Policies (Public Read, Authenticated Admin Write)
-- -----------------------------------------------------------------------------

-- Programs Policies
CREATE POLICY "Allow public read-only access for programs" ON public.programs FOR SELECT USING (true);
CREATE POLICY "Allow authenticated users to insert programs" ON public.programs FOR INSERT WITH CHECK (auth.role() = 'authenticated');
CREATE POLICY "Allow authenticated users to update programs" ON public.programs FOR UPDATE USING (auth.role() = 'authenticated');
CREATE POLICY "Allow authenticated users to delete programs" ON public.programs FOR DELETE USING (auth.role() = 'authenticated');

-- Gallery Policies
CREATE POLICY "Allow public read-only access for gallery" ON public.gallery FOR SELECT USING (true);
CREATE POLICY "Allow authenticated users to insert gallery" ON public.gallery FOR INSERT WITH CHECK (auth.role() = 'authenticated');
CREATE POLICY "Allow authenticated users to update gallery" ON public.gallery FOR UPDATE USING (auth.role() = 'authenticated');
CREATE POLICY "Allow authenticated users to delete gallery" ON public.gallery FOR DELETE USING (auth.role() = 'authenticated');

-- Sermons Policies
CREATE POLICY "Allow public read-only access for sermons" ON public.sermons FOR SELECT USING (true);
CREATE POLICY "Allow authenticated users to insert sermons" ON public.sermons FOR INSERT WITH CHECK (auth.role() = 'authenticated');
CREATE POLICY "Allow authenticated users to update sermons" ON public.sermons FOR UPDATE USING (auth.role() = 'authenticated');
CREATE POLICY "Allow authenticated users to delete sermons" ON public.sermons FOR DELETE USING (auth.role() = 'authenticated');

-- Testimonials Policies
-- Public can read only approved testimonials
CREATE POLICY "Allow public read-only access for approved testimonials" ON public.testimonials FOR SELECT USING (is_approved = true);
-- Public can submit new testimonials
CREATE POLICY "Allow public to insert testimonials" ON public.testimonials FOR INSERT WITH CHECK (true);
-- Authenticated admins can query and update everything
CREATE POLICY "Allow authenticated users to manage testimonials" ON public.testimonials FOR ALL USING (auth.role() = 'authenticated');

-- Academy Enrollments Policies
-- Anyone can enroll (insert)
CREATE POLICY "Allow public to insert academy_enrollments" ON public.academy_enrollments FOR INSERT WITH CHECK (true);
-- 6. Hero Banners Table
CREATE TABLE public.hero_banners (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    title VARCHAR(255),
    image_url TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 7. Course Registrations Table (Academy)
CREATE TABLE public.course_registrations (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(100),
    course VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 8. Volunteers Table
CREATE TABLE public.volunteers (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(100) NOT NULL,
    areas_of_interest VARCHAR(255) NOT NULL,
    message TEXT,
    status VARCHAR(50) DEFAULT 'pending',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- 9. Members Table
CREATE TABLE public.members (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255),
    phone VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    growth_track_level VARCHAR(100) DEFAULT 'None',
    department VARCHAR(100) DEFAULT 'None',
    service_status VARCHAR(50) DEFAULT 'Active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- -----------------------------------------------------------------------------
-- Enable Row Level Security (RLS) for new tables
-- -----------------------------------------------------------------------------
ALTER TABLE public.hero_banners ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.course_registrations ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.volunteers ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.members ENABLE ROW LEVEL SECURITY;

-- -----------------------------------------------------------------------------
-- Create Policies for new tables
-- -----------------------------------------------------------------------------

-- Hero Banners
CREATE POLICY "Allow public read-only access for hero_banners" ON public.hero_banners FOR SELECT USING (true);
CREATE POLICY "Allow authenticated users to insert hero_banners" ON public.hero_banners FOR INSERT WITH CHECK (auth.role() = 'authenticated');
CREATE POLICY "Allow authenticated users to update hero_banners" ON public.hero_banners FOR UPDATE USING (auth.role() = 'authenticated');
CREATE POLICY "Allow authenticated users to delete hero_banners" ON public.hero_banners FOR DELETE USING (auth.role() = 'authenticated');

-- Course Registrations
CREATE POLICY "Allow public to read course_registrations" ON public.course_registrations FOR SELECT USING (true);
CREATE POLICY "Allow public to insert course_registrations" ON public.course_registrations FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow authenticated users to manage course_registrations" ON public.course_registrations FOR ALL USING (auth.role() = 'authenticated');

-- Volunteers
CREATE POLICY "Allow public to insert volunteers" ON public.volunteers FOR INSERT WITH CHECK (true);
CREATE POLICY "Allow authenticated users to manage volunteers" ON public.volunteers FOR ALL USING (auth.role() = 'authenticated');

-- Members
CREATE POLICY "Allow public to read members" ON public.members FOR SELECT USING (true);
CREATE POLICY "Allow authenticated users to manage members" ON public.members FOR ALL USING (auth.role() = 'authenticated');

-- 11. Schools Table
CREATE TABLE public.schools (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    name VARCHAR(255) NOT NULL UNIQUE,
    is_enrollment_active BOOLEAN DEFAULT false,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- Enable RLS
ALTER TABLE public.schools ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Allow public to read schools" ON public.schools FOR SELECT USING (true);
CREATE POLICY "Allow authenticated users to manage schools" ON public.schools FOR ALL USING (auth.role() = 'authenticated');

-- Seed Data for Schools
INSERT INTO public.schools (name, is_enrollment_active)
VALUES 
    ('100 Level (Membership)', true),
    ('200 Level (Spiritual Empowerment)', true),
    ('300 Level (Strategic Intercession)', true),
    ('400 Level (Leadership Development)', true),
    ('500 Level (School of Deployment)', true),
    ('School of Marital Fulfilment', false);

-- 12. Course Materials Table
CREATE TABLE public.course_materials (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    course_level VARCHAR(255) NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    video_url TEXT,
    document_url TEXT,
    is_locked BOOLEAN DEFAULT false,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT timezone('utc'::text, now()) NOT NULL
);

-- Enable RLS for Course Materials
ALTER TABLE public.course_materials ENABLE ROW LEVEL SECURITY;

-- Policies for Course Materials
CREATE POLICY "Allow public to read course_materials" ON public.course_materials FOR SELECT USING (true);
CREATE POLICY "Allow authenticated users to manage course_materials" ON public.course_materials FOR ALL USING (auth.role() = 'authenticated');

-- Seed Data for 100 Level (Membership)
INSERT INTO public.course_materials (course_level, title, description, video_url, document_url, is_locked)
VALUES 
    ('100 Level (Membership)', 'Module 1: Introduction to the Kingdom', '45 mins', 'https://www.youtube.com/watch?v=placeholder1', 'https://example.com/module1.pdf', false),
    ('100 Level (Membership)', 'Module 2: The Believer''s Identity', '1h 20 mins', 'https://www.youtube.com/watch?v=placeholder2', 'https://example.com/module2.pdf', false),
    ('100 Level (Membership)', 'Module 3: Faith and Foundation', '55 mins', 'https://www.youtube.com/watch?v=placeholder3', 'https://example.com/module3.pdf', false),
    ('100 Level (Membership)', 'Module 4: Principles of Prayer', '1h 10 mins', 'https://www.youtube.com/watch?v=placeholder4', 'https://example.com/module4.pdf', false),
    ('100 Level (Membership)', 'Module 5: The Holy Spirit', '1h 5 mins', 'https://www.youtube.com/watch?v=placeholder5', 'https://example.com/module5.pdf', false),
    ('100 Level (Membership)', 'Module 6: Stewardship and Giving', '50 mins', 'https://www.youtube.com/watch?v=placeholder6', 'https://example.com/module6.pdf', false),
    ('100 Level (Membership)', 'Module 7: Soul Winning & Evangelism', '1h 15 mins', 'https://www.youtube.com/watch?v=placeholder7', 'https://example.com/module7.pdf', true),
    ('100 Level (Membership)', 'Module 8: Church Vision and Values', '40 mins', 'https://www.youtube.com/watch?v=placeholder8', 'https://example.com/module8.pdf', true);


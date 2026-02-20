-- 001_create_tables.sql
-- Core tables for Talent Board AI

-- Organizations table
CREATE TABLE IF NOT EXISTS public.organizations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  logo_url TEXT,
  plan TEXT DEFAULT 'free' CHECK (plan IN ('free', 'pro')),
  created_at TIMESTAMPTZ DEFAULT now()
);

-- Profiles table (extends auth.users)
CREATE TABLE IF NOT EXISTS public.profiles (
  id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  first_name TEXT,
  last_name TEXT,
  role TEXT DEFAULT 'recruiter' CHECK (role IN ('recruiter', 'admin')),
  avatar_url TEXT,
  organization_id UUID REFERENCES public.organizations(id) ON DELETE SET NULL,
  created_at TIMESTAMPTZ DEFAULT now()
);

-- Jobs table
CREATE TABLE IF NOT EXISTS public.jobs (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title TEXT NOT NULL,
  description TEXT,
  department TEXT,
  location TEXT,
  contract_type TEXT DEFAULT 'CDI' CHECK (contract_type IN ('CDI', 'CDD', 'Freelance', 'Stage', 'Alternance')),
  status TEXT DEFAULT 'active' CHECK (status IN ('active', 'closed', 'draft')),
  required_skills TEXT[] DEFAULT '{}',
  salary_range TEXT,
  organization_id UUID REFERENCES public.organizations(id) ON DELETE CASCADE,
  created_by UUID REFERENCES public.profiles(id) ON DELETE SET NULL,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now()
);

-- Talents table
CREATE TABLE IF NOT EXISTS public.talents (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  first_name TEXT NOT NULL,
  last_name TEXT NOT NULL,
  email TEXT,
  phone TEXT,
  location TEXT,
  current_title TEXT,
  experience_years INTEGER DEFAULT 0,
  skills TEXT[] DEFAULT '{}',
  ai_summary TEXT,
  ai_score REAL DEFAULT 0 CHECK (ai_score >= 0 AND ai_score <= 100),
  skill_scores JSONB DEFAULT '{}',
  cv_url TEXT,
  source TEXT DEFAULT 'LinkedIn' CHECK (source IN ('LinkedIn', 'Indeed', 'Referral', 'Site Carriere', 'Autre')),
  avatar_url TEXT,
  organization_id UUID REFERENCES public.organizations(id) ON DELETE CASCADE,
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now()
);

-- Pipeline stages table (tracks stage transitions)
CREATE TABLE IF NOT EXISTS public.pipeline_stages (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  talent_id UUID NOT NULL REFERENCES public.talents(id) ON DELETE CASCADE,
  job_id UUID NOT NULL REFERENCES public.jobs(id) ON DELETE CASCADE,
  stage TEXT NOT NULL DEFAULT 'applied' CHECK (stage IN ('applied', 'screening', 'interview', 'shortlisted', 'hired', 'rejected')),
  moved_at TIMESTAMPTZ DEFAULT now(),
  moved_by UUID REFERENCES public.profiles(id) ON DELETE SET NULL,
  notes TEXT
);

-- Talent-job match scores
CREATE TABLE IF NOT EXISTS public.talent_job_matches (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  talent_id UUID NOT NULL REFERENCES public.talents(id) ON DELETE CASCADE,
  job_id UUID NOT NULL REFERENCES public.jobs(id) ON DELETE CASCADE,
  match_score REAL DEFAULT 0 CHECK (match_score >= 0 AND match_score <= 100),
  matched_skills TEXT[] DEFAULT '{}',
  created_at TIMESTAMPTZ DEFAULT now(),
  UNIQUE(talent_id, job_id)
);

-- Indexes for performance
CREATE INDEX IF NOT EXISTS idx_talents_org ON public.talents(organization_id);
CREATE INDEX IF NOT EXISTS idx_jobs_org ON public.jobs(organization_id);
CREATE INDEX IF NOT EXISTS idx_pipeline_talent ON public.pipeline_stages(talent_id);
CREATE INDEX IF NOT EXISTS idx_pipeline_job ON public.pipeline_stages(job_id);
CREATE INDEX IF NOT EXISTS idx_pipeline_stage ON public.pipeline_stages(stage);
CREATE INDEX IF NOT EXISTS idx_matches_talent ON public.talent_job_matches(talent_id);
CREATE INDEX IF NOT EXISTS idx_matches_job ON public.talent_job_matches(job_id);
CREATE INDEX IF NOT EXISTS idx_profiles_org ON public.profiles(organization_id);

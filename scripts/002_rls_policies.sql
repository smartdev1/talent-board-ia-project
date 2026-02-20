-- 002_rls_policies.sql
-- Row Level Security policies for all tables

-- Enable RLS on all tables
ALTER TABLE public.organizations ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.jobs ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.talents ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.pipeline_stages ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.talent_job_matches ENABLE ROW LEVEL SECURITY;

-- Helper function: get the organization_id of the current user
CREATE OR REPLACE FUNCTION public.get_user_org_id()
RETURNS UUID
LANGUAGE sql
STABLE
SECURITY DEFINER
SET search_path = public
AS $$
  SELECT organization_id FROM public.profiles WHERE id = auth.uid();
$$;

-- Organizations: users can only see their own org
CREATE POLICY "org_select" ON public.organizations
  FOR SELECT USING (id = public.get_user_org_id());

-- Profiles: users can see profiles in their org, update their own
CREATE POLICY "profiles_select_org" ON public.profiles
  FOR SELECT USING (organization_id = public.get_user_org_id());

CREATE POLICY "profiles_insert_own" ON public.profiles
  FOR INSERT WITH CHECK (id = auth.uid());

CREATE POLICY "profiles_update_own" ON public.profiles
  FOR UPDATE USING (id = auth.uid());

-- Jobs: scoped by organization
CREATE POLICY "jobs_select_org" ON public.jobs
  FOR SELECT USING (organization_id = public.get_user_org_id());

CREATE POLICY "jobs_insert_org" ON public.jobs
  FOR INSERT WITH CHECK (organization_id = public.get_user_org_id());

CREATE POLICY "jobs_update_org" ON public.jobs
  FOR UPDATE USING (organization_id = public.get_user_org_id());

CREATE POLICY "jobs_delete_org" ON public.jobs
  FOR DELETE USING (organization_id = public.get_user_org_id());

-- Talents: scoped by organization
CREATE POLICY "talents_select_org" ON public.talents
  FOR SELECT USING (organization_id = public.get_user_org_id());

CREATE POLICY "talents_insert_org" ON public.talents
  FOR INSERT WITH CHECK (organization_id = public.get_user_org_id());

CREATE POLICY "talents_update_org" ON public.talents
  FOR UPDATE USING (organization_id = public.get_user_org_id());

CREATE POLICY "talents_delete_org" ON public.talents
  FOR DELETE USING (organization_id = public.get_user_org_id());

-- Pipeline stages: scoped via talent's organization
CREATE POLICY "pipeline_select_org" ON public.pipeline_stages
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM public.talents t
      WHERE t.id = talent_id AND t.organization_id = public.get_user_org_id()
    )
  );

CREATE POLICY "pipeline_insert_org" ON public.pipeline_stages
  FOR INSERT WITH CHECK (
    EXISTS (
      SELECT 1 FROM public.talents t
      WHERE t.id = talent_id AND t.organization_id = public.get_user_org_id()
    )
  );

CREATE POLICY "pipeline_update_org" ON public.pipeline_stages
  FOR UPDATE USING (
    EXISTS (
      SELECT 1 FROM public.talents t
      WHERE t.id = talent_id AND t.organization_id = public.get_user_org_id()
    )
  );

-- Talent-job matches: scoped via talent's organization
CREATE POLICY "matches_select_org" ON public.talent_job_matches
  FOR SELECT USING (
    EXISTS (
      SELECT 1 FROM public.talents t
      WHERE t.id = talent_id AND t.organization_id = public.get_user_org_id()
    )
  );

CREATE POLICY "matches_insert_org" ON public.talent_job_matches
  FOR INSERT WITH CHECK (
    EXISTS (
      SELECT 1 FROM public.talents t
      WHERE t.id = talent_id AND t.organization_id = public.get_user_org_id()
    )
  );

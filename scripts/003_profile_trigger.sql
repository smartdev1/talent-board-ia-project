-- 003_profile_trigger.sql
-- Auto-create profile row on user signup

CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS TRIGGER
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  default_org_id UUID;
BEGIN
  -- Get or create a default demo organization
  SELECT id INTO default_org_id FROM public.organizations WHERE name = 'TalentBoard Demo' LIMIT 1;
  
  IF default_org_id IS NULL THEN
    INSERT INTO public.organizations (name, plan)
    VALUES ('TalentBoard Demo', 'pro')
    RETURNING id INTO default_org_id;
  END IF;

  INSERT INTO public.profiles (id, first_name, last_name, role, organization_id)
  VALUES (
    new.id,
    COALESCE(new.raw_user_meta_data ->> 'first_name', 'Utilisateur'),
    COALESCE(new.raw_user_meta_data ->> 'last_name', ''),
    'recruiter',
    default_org_id
  )
  ON CONFLICT (id) DO NOTHING;

  RETURN new;
END;
$$;

DROP TRIGGER IF EXISTS on_auth_user_created ON auth.users;

CREATE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW
  EXECUTE FUNCTION public.handle_new_user();

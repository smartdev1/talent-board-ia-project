export type Organization = {
  id: string
  name: string
  logo_url: string | null
  plan: 'free' | 'pro'
  created_at: string
}

export type Profile = {
  id: string
  first_name: string | null
  last_name: string | null
  role: 'recruiter' | 'admin'
  avatar_url: string | null
  organization_id: string | null
  created_at: string
}

export type Job = {
  id: string
  title: string
  description: string | null
  department: string | null
  location: string | null
  contract_type: 'CDI' | 'CDD' | 'Freelance' | 'Stage' | 'Alternance'
  status: 'active' | 'closed' | 'draft'
  required_skills: string[]
  salary_range: string | null
  organization_id: string | null
  created_by: string | null
  created_at: string
  updated_at: string
}

export type Talent = {
  id: string
  first_name: string
  last_name: string
  email: string | null
  phone: string | null
  location: string | null
  current_title: string | null
  experience_years: number
  skills: string[]
  ai_summary: string | null
  ai_score: number
  skill_scores: Record<string, number>
  cv_url: string | null
  source: 'LinkedIn' | 'Indeed' | 'Referral' | 'Site Carriere' | 'Autre'
  avatar_url: string | null
  organization_id: string | null
  created_at: string
  updated_at: string
}

export type PipelineStage = {
  id: string
  talent_id: string
  job_id: string
  stage: 'applied' | 'screening' | 'interview' | 'shortlisted' | 'hired' | 'rejected'
  moved_at: string
  moved_by: string | null
  notes: string | null
}

export type TalentJobMatch = {
  id: string
  talent_id: string
  job_id: string
  match_score: number
  matched_skills: string[]
  created_at: string
}

export type TalentWithPipeline = Talent & {
  pipeline_stages: (PipelineStage & { jobs?: Job })[]
  talent_job_matches: TalentJobMatch[]
}

export type JobWithCounts = Job & {
  talent_count: number
  pipeline_stages: PipelineStage[]
}

export const STAGE_LABELS: Record<PipelineStage['stage'], string> = {
  applied: 'Postule',
  screening: 'Pre-selection',
  interview: 'Entretien',
  shortlisted: 'Shortliste',
  hired: 'Recrute',
  rejected: 'Refuse',
}

export const STAGE_COLORS: Record<PipelineStage['stage'], string> = {
  applied: 'bg-chart-2/15 text-chart-2 border-chart-2/30',
  screening: 'bg-warning/15 text-warning border-warning/30',
  interview: 'bg-primary/15 text-primary border-primary/30',
  shortlisted: 'bg-chart-4/15 text-chart-4 border-chart-4/30',
  hired: 'bg-success/15 text-success border-success/30',
  rejected: 'bg-destructive/15 text-destructive border-destructive/30',
}

export const CONTRACT_LABELS: Record<Job['contract_type'], string> = {
  CDI: 'CDI',
  CDD: 'CDD',
  Freelance: 'Freelance',
  Stage: 'Stage',
  Alternance: 'Alternance',
}

export const SOURCE_LABELS: Record<Talent['source'], string> = {
  LinkedIn: 'LinkedIn',
  Indeed: 'Indeed',
  Referral: 'Cooptation',
  'Site Carriere': 'Site Carriere',
  Autre: 'Autre',
}

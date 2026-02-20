-- 004_seed_data.sql
-- Seed realistic French demo data

-- Create the demo organization
INSERT INTO public.organizations (id, name, logo_url, plan)
VALUES ('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'TalentBoard Demo', NULL, 'pro')
ON CONFLICT (id) DO NOTHING;

-- Seed Jobs
INSERT INTO public.jobs (id, title, description, department, location, contract_type, status, required_skills, salary_range, organization_id, created_at) VALUES
('b1000000-0000-0000-0000-000000000001', 'Developpeur Full-Stack Senior', 'Nous recherchons un developpeur full-stack senior pour rejoindre notre equipe produit. Vous travaillerez sur des fonctionnalites critiques et participerez a l architecture technique.', 'Engineering', 'Paris, France', 'CDI', 'active', ARRAY['React', 'Node.js', 'TypeScript', 'PostgreSQL', 'Docker'], '55k - 70k EUR', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', now() - interval '30 days'),
('b1000000-0000-0000-0000-000000000002', 'Designer UX/UI', 'Rejoignez notre equipe design pour creer des experiences utilisateur exceptionnelles. Vous serez responsable du design system et des parcours utilisateurs.', 'Design', 'Lyon, France', 'CDI', 'active', ARRAY['Figma', 'Design System', 'Prototypage', 'User Research', 'UI Design'], '40k - 55k EUR', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', now() - interval '20 days'),
('b1000000-0000-0000-0000-000000000003', 'Chef de Projet Digital', 'Pilotez nos projets digitaux de A a Z. Coordination des equipes, suivi budgetaire et reporting aux parties prenantes.', 'Management', 'Paris, France', 'CDI', 'active', ARRAY['Agile', 'Scrum', 'JIRA', 'Communication', 'Gestion de projet'], '50k - 65k EUR', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', now() - interval '15 days'),
('b1000000-0000-0000-0000-000000000004', 'Data Scientist', 'Exploitez les donnees pour generer des insights business. Vous developperez des modeles de machine learning et des tableaux de bord analytiques.', 'Data', 'Toulouse, France', 'CDI', 'active', ARRAY['Python', 'Machine Learning', 'SQL', 'TensorFlow', 'Statistiques'], '50k - 70k EUR', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', now() - interval '10 days'),
('b1000000-0000-0000-0000-000000000005', 'Developpeur Mobile React Native', 'Developpez nos applications mobiles iOS et Android. Vous travaillerez en etroite collaboration avec l equipe backend.', 'Engineering', 'Remote', 'Freelance', 'active', ARRAY['React Native', 'TypeScript', 'iOS', 'Android', 'REST API'], '400 - 550 EUR/jour', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', now() - interval '5 days'),
('b1000000-0000-0000-0000-000000000006', 'Responsable Marketing Digital', 'Definissez et executez la strategie marketing digitale. SEO, SEA, social media et content marketing.', 'Marketing', 'Bordeaux, France', 'CDD', 'closed', ARRAY['SEO', 'Google Ads', 'Analytics', 'Content Marketing', 'Social Media'], '42k - 55k EUR', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', now() - interval '60 days'),
('b1000000-0000-0000-0000-000000000007', 'Ingenieur DevOps', 'Automatisez et optimisez nos pipelines CI/CD. Infrastructure as Code et monitoring des systemes de production.', 'Engineering', 'Paris, France', 'CDI', 'draft', ARRAY['AWS', 'Docker', 'Kubernetes', 'Terraform', 'CI/CD'], '55k - 75k EUR', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', now() - interval '2 days');

-- Seed Talents
INSERT INTO public.talents (id, first_name, last_name, email, phone, location, current_title, experience_years, skills, ai_summary, ai_score, skill_scores, source, organization_id, created_at) VALUES
('c1000000-0000-0000-0000-000000000001', 'Sophie', 'Martin', 'sophie.martin@email.com', '+33 6 12 34 56 78', 'Paris, France', 'Developpeuse Full-Stack', 5, ARRAY['React', 'Node.js', 'TypeScript', 'PostgreSQL', 'Docker', 'GraphQL'], 'Developpeuse full-stack experimentee avec 5 ans d experience. Excellente maitrise de React et Node.js. A dirige la refonte technique d une plateforme SaaS (100k+ utilisateurs). Forte capacite d adaptation et esprit d equipe remarquable.', 92, '{"React": 95, "Node.js": 88, "TypeScript": 90, "PostgreSQL": 82, "Docker": 75, "GraphQL": 80}', 'LinkedIn', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', now() - interval '28 days'),
('c1000000-0000-0000-0000-000000000002', 'Thomas', 'Dubois', 'thomas.dubois@email.com', '+33 6 23 45 67 89', 'Lyon, France', 'Designer UX Senior', 7, ARRAY['Figma', 'Design System', 'Prototypage', 'User Research', 'UI Design', 'Adobe XD'], 'Designer UX senior avec 7 ans d experience dans le design de produits numeriques. Expert en design system et methodologies de recherche utilisateur. A concu les interfaces de 3 applications mobiles primees.', 88, '{"Figma": 95, "Design System": 90, "Prototypage": 85, "User Research": 88, "UI Design": 92, "Adobe XD": 78}', 'Referral', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', now() - interval '25 days'),
('c1000000-0000-0000-0000-000000000003', 'Marie', 'Laurent', 'marie.laurent@email.com', '+33 6 34 56 78 90', 'Paris, France', 'Chef de Projet Agile', 8, ARRAY['Agile', 'Scrum', 'JIRA', 'Communication', 'Gestion de projet', 'SAFe'], 'Chef de projet certifiee PMP et SAFe avec 8 ans d experience. Specialisee dans la gestion de projets digitaux complexes. Track record de 15+ projets livres dans les delais et le budget.', 85, '{"Agile": 92, "Scrum": 90, "JIRA": 85, "Communication": 88, "Gestion de projet": 95, "SAFe": 80}', 'LinkedIn', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', now() - interval '22 days'),
('c1000000-0000-0000-0000-000000000004', 'Alexandre', 'Petit', 'alexandre.petit@email.com', '+33 6 45 67 89 01', 'Toulouse, France', 'Data Scientist', 4, ARRAY['Python', 'Machine Learning', 'SQL', 'TensorFlow', 'Statistiques', 'Pandas'], 'Data scientist avec 4 ans d experience en machine learning applique. A developpe des modeles de prediction avec une precision de 94%. Doctorat en mathematiques appliquees de l Universite de Toulouse.', 90, '{"Python": 92, "Machine Learning": 88, "SQL": 80, "TensorFlow": 85, "Statistiques": 90, "Pandas": 88}', 'Indeed', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', now() - interval '20 days'),
('c1000000-0000-0000-0000-000000000005', 'Camille', 'Moreau', 'camille.moreau@email.com', '+33 6 56 78 90 12', 'Remote', 'Developpeuse Mobile', 3, ARRAY['React Native', 'TypeScript', 'iOS', 'Android', 'REST API', 'Firebase'], 'Developpeuse mobile React Native avec 3 ans d experience. A publie 5 applications sur l App Store et le Play Store. Passionnee par la performance mobile et l experience utilisateur fluide.', 78, '{"React Native": 88, "TypeScript": 82, "iOS": 75, "Android": 72, "REST API": 80, "Firebase": 78}', 'Site Carriere', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', now() - interval '18 days'),
('c1000000-0000-0000-0000-000000000006', 'Lucas', 'Bernard', 'lucas.bernard@email.com', '+33 6 67 89 01 23', 'Paris, France', 'Ingenieur DevOps', 6, ARRAY['AWS', 'Docker', 'Kubernetes', 'Terraform', 'CI/CD', 'Linux'], 'Ingenieur DevOps avec 6 ans d experience en infrastructure cloud. Certifie AWS Solutions Architect Professional. A reduit les couts d infrastructure de 40% via l optimisation des ressources cloud.', 86, '{"AWS": 92, "Docker": 90, "Kubernetes": 85, "Terraform": 88, "CI/CD": 90, "Linux": 85}', 'LinkedIn', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', now() - interval '15 days'),
('c1000000-0000-0000-0000-000000000007', 'Emma', 'Garcia', 'emma.garcia@email.com', '+33 6 78 90 12 34', 'Bordeaux, France', 'Responsable Marketing', 5, ARRAY['SEO', 'Google Ads', 'Analytics', 'Content Marketing', 'Social Media', 'Email Marketing'], 'Responsable marketing digital avec 5 ans d experience. A triple le trafic organique d un site e-commerce en 18 mois. Experte en strategie de contenu et acquisition payante.', 82, '{"SEO": 90, "Google Ads": 85, "Analytics": 88, "Content Marketing": 92, "Social Media": 80, "Email Marketing": 78}', 'Referral', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', now() - interval '12 days'),
('c1000000-0000-0000-0000-000000000008', 'Hugo', 'Roux', 'hugo.roux@email.com', '+33 6 89 01 23 45', 'Paris, France', 'Developpeur Backend', 3, ARRAY['Node.js', 'TypeScript', 'PostgreSQL', 'Redis', 'Docker', 'NestJS'], 'Developpeur backend specialise NestJS avec 3 ans d experience. Forte expertise en API REST et microservices. A concu une architecture capable de gerer 10k requetes/seconde.', 75, '{"Node.js": 85, "TypeScript": 82, "PostgreSQL": 78, "Redis": 72, "Docker": 70, "NestJS": 88}', 'LinkedIn', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', now() - interval '10 days'),
('c1000000-0000-0000-0000-000000000009', 'Lea', 'Fournier', 'lea.fournier@email.com', '+33 6 90 12 34 56', 'Lyon, France', 'Product Designer', 4, ARRAY['Figma', 'UI Design', 'Prototypage', 'Design Thinking', 'Accessibilite', 'Motion Design'], 'Product designer creative avec 4 ans d experience. Specialisee en accessibilite et design inclusif. A ameliore le taux de conversion de 25% grace a une refonte UX basee sur des tests utilisateurs.', 80, '{"Figma": 88, "UI Design": 85, "Prototypage": 82, "Design Thinking": 78, "Accessibilite": 90, "Motion Design": 72}', 'Indeed', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', now() - interval '8 days'),
('c1000000-0000-0000-0000-000000000010', 'Nathan', 'Leroy', 'nathan.leroy@email.com', '+33 6 01 23 45 67', 'Nantes, France', 'Developpeur Front-End', 2, ARRAY['React', 'TypeScript', 'Tailwind CSS', 'Next.js', 'Jest', 'Storybook'], 'Developpeur front-end junior mais prometteur avec 2 ans d experience. Maitrise approfondie de React et Next.js. Contribue activement a des projets open-source. Fort potentiel de croissance.', 70, '{"React": 80, "TypeScript": 75, "Tailwind CSS": 82, "Next.js": 78, "Jest": 68, "Storybook": 72}', 'Site Carriere', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', now() - interval '5 days'),
('c1000000-0000-0000-0000-000000000011', 'Julie', 'Simon', 'julie.simon@email.com', '+33 6 11 22 33 44', 'Paris, France', 'Data Analyst', 3, ARRAY['SQL', 'Python', 'Tableau', 'Excel', 'Statistiques', 'Power BI'], 'Data analyst avec 3 ans d experience en business intelligence. Maitrise de SQL avancee et outils de visualisation. A automatise le reporting mensuel reduisant le temps de production de 70%.', 76, '{"SQL": 88, "Python": 75, "Tableau": 85, "Excel": 90, "Statistiques": 78, "Power BI": 82}', 'LinkedIn', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', now() - interval '3 days'),
('c1000000-0000-0000-0000-000000000012', 'Pierre', 'Michel', 'pierre.michel@email.com', '+33 6 22 33 44 55', 'Marseille, France', 'Architecte Cloud', 10, ARRAY['AWS', 'Azure', 'Kubernetes', 'Microservices', 'Securite', 'Architecture'], 'Architecte cloud senior avec 10 ans d experience. Double certification AWS et Azure. A concu l architecture de systemes critiques pour des entreprises du CAC 40. Expert en securite cloud.', 94, '{"AWS": 95, "Azure": 90, "Kubernetes": 88, "Microservices": 92, "Securite": 85, "Architecture": 95}', 'Referral', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', now() - interval '1 day'),
('c1000000-0000-0000-0000-000000000013', 'Chloe', 'Andre', 'chloe.andre@email.com', '+33 6 33 44 55 66', 'Paris, France', 'Scrum Master', 5, ARRAY['Scrum', 'Agile', 'Facilitation', 'Coaching', 'Kanban', 'Communication'], 'Scrum Master certifiee CSM et PSM II avec 5 ans d experience. Excellente facilitatrice, a accompagne 8 equipes dans leur transformation agile. Formatrice certifiee en agilite.', 83, '{"Scrum": 95, "Agile": 90, "Facilitation": 88, "Coaching": 85, "Kanban": 80, "Communication": 92}', 'LinkedIn', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', now() - interval '14 days'),
('c1000000-0000-0000-0000-000000000014', 'Maxime', 'Girard', 'maxime.girard@email.com', '+33 6 44 55 66 77', 'Lille, France', 'Developpeur Python', 4, ARRAY['Python', 'Django', 'FastAPI', 'PostgreSQL', 'Docker', 'Redis'], 'Developpeur Python polyvalent avec 4 ans d experience. Expert Django et FastAPI. A developpe une API performante servant 5M de requetes quotidiennes. Contributeur actif a la communaute Python.', 79, '{"Python": 90, "Django": 88, "FastAPI": 85, "PostgreSQL": 80, "Docker": 75, "Redis": 72}', 'Indeed', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', now() - interval '7 days'),
('c1000000-0000-0000-0000-000000000015', 'Ines', 'Dupont', 'ines.dupont@email.com', '+33 6 55 66 77 88', 'Paris, France', 'Lead Developpeuse', 8, ARRAY['React', 'TypeScript', 'Node.js', 'Architecture', 'Leadership', 'CI/CD'], 'Lead developpeuse avec 8 ans d experience. Gere une equipe de 6 developpeurs. Expertise pointue en architecture frontend et bonnes pratiques de developpement. Mentorat actif de developpeurs juniors.', 91, '{"React": 92, "TypeScript": 90, "Node.js": 85, "Architecture": 88, "Leadership": 90, "CI/CD": 82}', 'Referral', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', now() - interval '16 days');

-- Seed Pipeline Stages (current stage for each talent-job combination)
INSERT INTO public.pipeline_stages (talent_id, job_id, stage, moved_at, notes) VALUES
-- Job 1: Full-Stack Senior
('c1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000001', 'interview', now() - interval '5 days', 'Entretien technique prevu le 15 mars'),
('c1000000-0000-0000-0000-000000000008', 'b1000000-0000-0000-0000-000000000001', 'screening', now() - interval '3 days', 'CV en cours de review'),
('c1000000-0000-0000-0000-000000000010', 'b1000000-0000-0000-0000-000000000001', 'applied', now() - interval '2 days', NULL),
('c1000000-0000-0000-0000-000000000015', 'b1000000-0000-0000-0000-000000000001', 'shortlisted', now() - interval '1 day', 'Profil excellent, a prioriser'),
('c1000000-0000-0000-0000-000000000014', 'b1000000-0000-0000-0000-000000000001', 'rejected', now() - interval '4 days', 'Competences backend uniquement'),

-- Job 2: Designer UX/UI
('c1000000-0000-0000-0000-000000000002', 'b1000000-0000-0000-0000-000000000002', 'shortlisted', now() - interval '3 days', 'Portfolio impressionnant'),
('c1000000-0000-0000-0000-000000000009', 'b1000000-0000-0000-0000-000000000002', 'interview', now() - interval '2 days', 'Presentation portfolio prevue'),

-- Job 3: Chef de Projet
('c1000000-0000-0000-0000-000000000003', 'b1000000-0000-0000-0000-000000000003', 'hired', now() - interval '1 day', 'Offre acceptee - debut le 1er avril'),
('c1000000-0000-0000-0000-000000000013', 'b1000000-0000-0000-0000-000000000003', 'interview', now() - interval '4 days', 'Entretien final avec la direction'),

-- Job 4: Data Scientist
('c1000000-0000-0000-0000-000000000004', 'b1000000-0000-0000-0000-000000000004', 'interview', now() - interval '2 days', 'Test technique reussi - score 92%'),
('c1000000-0000-0000-0000-000000000011', 'b1000000-0000-0000-0000-000000000004', 'screening', now() - interval '1 day', 'Profil data analyst, verifier competences ML'),

-- Job 5: Mobile React Native
('c1000000-0000-0000-0000-000000000005', 'b1000000-0000-0000-0000-000000000005', 'screening', now() - interval '3 days', 'Verification references en cours'),
('c1000000-0000-0000-0000-000000000010', 'b1000000-0000-0000-0000-000000000005', 'applied', now() - interval '1 day', NULL),

-- Job 6: Marketing (closed)
('c1000000-0000-0000-0000-000000000007', 'b1000000-0000-0000-0000-000000000006', 'hired', now() - interval '30 days', 'Poste pourvu'),

-- Job 7: DevOps (draft)
('c1000000-0000-0000-0000-000000000006', 'b1000000-0000-0000-0000-000000000007', 'applied', now() - interval '1 day', 'Candidature spontanee'),
('c1000000-0000-0000-0000-000000000012', 'b1000000-0000-0000-0000-000000000007', 'applied', now() - interval '1 day', 'Profil surqualifie - architecte cloud');

-- Seed Talent-Job Matches
INSERT INTO public.talent_job_matches (talent_id, job_id, match_score, matched_skills) VALUES
-- Matches for Job 1: Full-Stack Senior
('c1000000-0000-0000-0000-000000000001', 'b1000000-0000-0000-0000-000000000001', 95, ARRAY['React', 'Node.js', 'TypeScript', 'PostgreSQL', 'Docker']),
('c1000000-0000-0000-0000-000000000015', 'b1000000-0000-0000-0000-000000000001', 88, ARRAY['React', 'TypeScript', 'Node.js']),
('c1000000-0000-0000-0000-000000000008', 'b1000000-0000-0000-0000-000000000001', 82, ARRAY['Node.js', 'TypeScript', 'PostgreSQL', 'Docker']),
('c1000000-0000-0000-0000-000000000010', 'b1000000-0000-0000-0000-000000000001', 65, ARRAY['React', 'TypeScript']),
('c1000000-0000-0000-0000-000000000014', 'b1000000-0000-0000-0000-000000000001', 60, ARRAY['PostgreSQL', 'Docker']),

-- Matches for Job 2: Designer UX/UI
('c1000000-0000-0000-0000-000000000002', 'b1000000-0000-0000-0000-000000000002', 96, ARRAY['Figma', 'Design System', 'Prototypage', 'User Research', 'UI Design']),
('c1000000-0000-0000-0000-000000000009', 'b1000000-0000-0000-0000-000000000002', 85, ARRAY['Figma', 'UI Design', 'Prototypage']),

-- Matches for Job 3: Chef de Projet
('c1000000-0000-0000-0000-000000000003', 'b1000000-0000-0000-0000-000000000003', 92, ARRAY['Agile', 'Scrum', 'JIRA', 'Communication', 'Gestion de projet']),
('c1000000-0000-0000-0000-000000000013', 'b1000000-0000-0000-0000-000000000003', 80, ARRAY['Scrum', 'Agile', 'Communication']),

-- Matches for Job 4: Data Scientist
('c1000000-0000-0000-0000-000000000004', 'b1000000-0000-0000-0000-000000000004', 93, ARRAY['Python', 'Machine Learning', 'SQL', 'TensorFlow', 'Statistiques']),
('c1000000-0000-0000-0000-000000000011', 'b1000000-0000-0000-0000-000000000004', 62, ARRAY['SQL', 'Python', 'Statistiques']),

-- Matches for Job 5: Mobile
('c1000000-0000-0000-0000-000000000005', 'b1000000-0000-0000-0000-000000000005', 90, ARRAY['React Native', 'TypeScript', 'iOS', 'Android', 'REST API']),
('c1000000-0000-0000-0000-000000000010', 'b1000000-0000-0000-0000-000000000005', 55, ARRAY['React', 'TypeScript']),

-- Matches for Job 6: Marketing
('c1000000-0000-0000-0000-000000000007', 'b1000000-0000-0000-0000-000000000006', 91, ARRAY['SEO', 'Google Ads', 'Analytics', 'Content Marketing', 'Social Media']),

-- Matches for Job 7: DevOps
('c1000000-0000-0000-0000-000000000006', 'b1000000-0000-0000-0000-000000000007', 88, ARRAY['AWS', 'Docker', 'Kubernetes', 'Terraform', 'CI/CD']),
('c1000000-0000-0000-0000-000000000012', 'b1000000-0000-0000-0000-000000000007', 92, ARRAY['AWS', 'Kubernetes', 'Securite', 'Architecture']);

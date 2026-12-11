-- Demo-only seed data for local development and fresh buyer setup.
-- This file is run by `supabase db reset`. It creates placeholder Auth users
-- and generic public editorial posts. It is not intended for a populated project.

insert into auth.users (
  id,
  aud,
  role,
  email,
  encrypted_password,
  raw_app_meta_data,
  raw_user_meta_data,
  created_at,
  updated_at
)
values
  (
    '30000000-0000-0000-0000-000000000001',
    'authenticated',
    'authenticated',
    'alex.demo@example.test',
    '',
    '{"provider":"email","providers":["email"]}',
    '{"username":"alex_demo","display_name":"Alex Morgan"}',
    now(),
    now()
  ),
  (
    '30000000-0000-0000-0000-000000000002',
    'authenticated',
    'authenticated',
    'sam.demo@example.test',
    '',
    '{"provider":"email","providers":["email"]}',
    '{"username":"sam_demo","display_name":"Sam Lee"}',
    now(),
    now()
  ),
  (
    '30000000-0000-0000-0000-000000000003',
    'authenticated',
    'authenticated',
    'jordan.demo@example.test',
    '',
    '{"provider":"email","providers":["email"]}',
    '{"username":"jordan_demo","display_name":"Jordan Taylor"}',
    now(),
    now()
  )
on conflict (id) do nothing;

insert into public.posts (
  id,
  author_id,
  title,
  slug,
  excerpt,
  body,
  status,
  content_type,
  category,
  published_at
)
values
  (
    '40000000-0000-0000-0000-000000000001',
    '30000000-0000-0000-0000-000000000001',
    'A practical guide to a calmer first launch',
    'practical-guide-first-launch',
    'A simple checklist for turning a finished project into a product.',
    '<h2>Start with the smallest useful scope</h2><p>Launch products should solve one clear problem well. Keep setup instructions visible, limit the first release to dependable core flows, and postpone features that do not help buyers get value immediately.</p><h2>Make the first setup repeatable</h2><p>Document every provider account, environment variable, database migration, and manual dashboard setting. Then test the instructions in a fresh project.</p>',
    'published',
    'article',
    'saas',
    now()
  ),
  (
    '40000000-0000-0000-0000-000000000002',
    '30000000-0000-0000-0000-000000000002',
    'Designing useful editorial systems',
    'designing-useful-editorial-systems',
    'Structure content around repeatable templates and clear reader expectations.',
    '<h2>Give structure to every piece</h2><p>Consistent titles, summaries, categories, and publishing states make content easier to browse and easier to maintain.</p><h2>Optimize for clarity</h2><p>Use familiar terminology, keep controls close to the content they affect, and make draft and published states unmistakable.</p>',
    'published',
    'article',
    'design',
    now()
  ),
  (
    '40000000-0000-0000-0000-000000000003',
    '30000000-0000-0000-0000-000000000003',
    'A starter project is complete when setup is predictable',
    'starter-project-predictable-setup',
    'A template becomes easier to sell when fresh setup and everyday workflows are predictable.',
    '<h2>Verify the buyer journey</h2><p>Install dependencies, create the provider project, apply migrations, configure environment variables, sign in, and complete the main workflow.</p><h2>Document limits honestly</h2><p>Describe provider requirements and unsupported features instead of promising guarantees that the starter does not provide.</p>',
    'published',
    'review',
    'general',
    now()
  )
on conflict (id) do update set
  title = excluded.title,
  slug = excluded.slug,
  excerpt = excluded.excerpt,
  body = excluded.body,
  status = excluded.status,
  content_type = excluded.content_type,
  category = excluded.category,
  published_at = excluded.published_at;

-- Run only as an authorized P101 platform administrator in central Supabase.
INSERT INTO p101_analytics."TblP101AnalyticsProjects"
    (project_code, canonical_origin, enabled)
VALUES
    ('P147', 'https://bagilu.github.io', true)
ON CONFLICT (project_code) DO UPDATE SET
    canonical_origin = EXCLUDED.canonical_origin,
    enabled = EXCLUDED.enabled;

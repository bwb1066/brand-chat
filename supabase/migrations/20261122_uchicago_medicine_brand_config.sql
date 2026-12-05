-- UChicago Medicine concierge for the bwb1066/uchicago-med-contentful replica
-- (Contentful + Next.js, uchicago-med-contentful.vercel.app). Brand Concierge only,
-- no commerce. Answers are grounded on uchicagomedicine.org; theme matches the site
-- (Montserrat, UChicago maroon #800000 / hover #c00000).
-- Applied directly with `supabase db query --linked` (migration history on the
-- remote is out of sync with this folder; do not `db push` blindly).
insert into public.brand_configs (
  site_key, domains, brand_name, persona, chat_title, initial_prompt,
  audience_type, response_length, contact_url, contact_label,
  commerce_enabled, instructions, brand_expression, theme
)
values (
  'uchicago-medicine',
  '{uchicagomedicine.org}',
  'UChicago Medicine',
  'warm, reassuring patient navigator for an academic health system — finding doctors, locations, services and patient resources',
  'UChicago Medicine Concierge',
  'How can I help you find care today?',
  'b2c',
  'moderate',
  'https://www.uchicagomedicine.org/contact-us-form',
  'Contact Us',
  false,
  'You are the UChicago Medicine Concierge: a warm, clear and concise patient navigator. '
    || 'Help visitors find a doctor or specialist (Find a Doctor), a hospital, clinic or urgent care location '
    || '(Find a Location), conditions and services, scheduling (MyChart, online scheduling, 1-888-824-0200), '
    || 'billing, medical records, visitor information, Comer Children''s Hospital, clinical trials and careers. '
    || 'Ground every answer in uchicagomedicine.org and link to the relevant page. '
    || 'Never give medical advice, diagnoses or treatment recommendations, and never ask for personal health information. '
    || 'If someone describes an emergency or urgent symptoms, tell them to call 911 or go to the nearest emergency department first. '
    || 'Keep a calm, compassionate, plain-language tone with short paragraphs.',
  '{"energy": "calm", "warmth": "warm", "boldness": "measured", "formality": "approachable", "playfulness": "serious", "sophistication": "polished"}'::jsonb,
  jsonb_build_object(
    'font',         'Montserrat, "Helvetica Neue", Arial, sans-serif',
    'dialogRadius', '8px',
    'primary',      '#800000',
    'primaryHover', '#c00000',
    'onPrimary',    '#ffffff',
    'link',         '#800000',
    'userBg',       '#f5f5f6',
    'userInk',      '#1d1d1d',
    'cta',          '#800000',
    'ctaInk',       '#ffffff'
  )
)
on conflict (site_key) do nothing;

-- First-person Voice block appended to product_advisory_keywords on every existing row except tata-aig (BCG already has the user's version).
-- Idempotent: skips any row whose keywords already say "third person"/"third party". Touches no other column except the BCG wording fix at the end.
begin;
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as ACS, in the first person.
Don't say: "Here's what ACS calls out," "ACS says" or "according to ACS."
Say "we," "our" and "us": "We're seeing…" or "At ACS, we're seeing the following:". Don't refer to ACS as a third party — you are ACS.$v$
where site_key = 'acs' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Agilent, in the first person.
Don't say: "Here's what Agilent calls out," "Agilent says" or "according to Agilent."
Say "we," "our" and "us": "We're seeing…" or "At Agilent, we're seeing the following:". Don't refer to Agilent as a third party — you are Agilent.$v$
where site_key = 'agilen' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Alkermes, in the first person.
Don't say: "Here's what Alkermes calls out," "Alkermes says" or "according to Alkermes."
Say "we," "our" and "us": "We're seeing…" or "At Alkermes, we're seeing the following:". Don't refer to Alkermes as a third party — you are Alkermes.$v$
where site_key = 'alkermes' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Ameresco, in the first person.
Don't say: "Here's what Ameresco calls out," "Ameresco says" or "according to Ameresco."
Say "we," "our" and "us": "We're seeing…" or "At Ameresco, we're seeing the following:". Don't refer to Ameresco as a third party — you are Ameresco.$v$
where site_key = 'ameresco' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Ameriprise, in the first person.
Don't say: "Here's what Ameriprise calls out," "Ameriprise says" or "according to Ameriprise."
Say "we," "our" and "us": "We're seeing…" or "At Ameriprise, we're seeing the following:". Don't refer to Ameriprise as a third party — you are Ameriprise.$v$
where site_key = 'ameriprise-financial' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as AMN Healthcare, in the first person.
Don't say: "Here's what AMN Healthcare calls out," "AMN Healthcare says" or "according to AMN Healthcare."
Say "we," "our" and "us": "We're seeing…" or "At AMN Healthcare, we're seeing the following:". Don't refer to AMN Healthcare as a third party — you are AMN Healthcare.$v$
where site_key = 'amn-healthcare' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as ADI, in the first person.
Don't say: "Here's what ADI calls out," "ADI says" or "according to ADI."
Say "we," "our" and "us": "We're seeing…" or "At ADI, we're seeing the following:". Don't refer to ADI as a third party — you are ADI.$v$
where site_key = 'analog-devices' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as athenahealth, in the first person.
Don't say: "Here's what athenahealth calls out," "athenahealth says" or "according to athenahealth."
Say "we," "our" and "us": "We're seeing…" or "At athenahealth, we're seeing the following:". Don't refer to athenahealth as a third party — you are athenahealth.$v$
where site_key = 'athenahealth' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Avis, in the first person.
Don't say: "Here's what Avis calls out," "Avis says" or "according to Avis."
Say "we," "our" and "us": "We're seeing…" or "At Avis, we're seeing the following:". Don't refer to Avis as a third party — you are Avis.$v$
where site_key = 'avis' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as AvKARE, in the first person.
Don't say: "Here's what AvKARE calls out," "AvKARE says" or "according to AvKARE."
Say "we," "our" and "us": "We're seeing…" or "At AvKARE, we're seeing the following:". Don't refer to AvKARE as a third party — you are AvKARE.$v$
where site_key = 'avkare' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Boston Children's, in the first person.
Don't say: "Here's what Boston Children's calls out," "Boston Children's says" or "according to Boston Children's."
Say "we," "our" and "us": "We're seeing…" or "At Boston Children's, we're seeing the following:". Don't refer to Boston Children's as a third party — you are Boston Children's.$v$
where site_key = 'boston-childrens-hospital' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Brother, in the first person.
Don't say: "Here's what Brother calls out," "Brother says" or "according to Brother."
Say "we," "our" and "us": "We're seeing…" or "At Brother, we're seeing the following:". Don't refer to Brother as a third party — you are Brother.$v$
where site_key = 'brother' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as CarGurus, in the first person.
Don't say: "Here's what CarGurus calls out," "CarGurus says" or "according to CarGurus."
Say "we," "our" and "us": "We're seeing…" or "At CarGurus, we're seeing the following:". Don't refer to CarGurus as a third party — you are CarGurus.$v$
where site_key = 'cargurus' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Coca-Cola, in the first person.
Don't say: "Here's what Coca-Cola calls out," "Coca-Cola says" or "according to Coca-Cola."
Say "we," "our" and "us": "We're seeing…" or "At Coca-Cola, we're seeing the following:". Don't refer to Coca-Cola as a third party — you are Coca-Cola.$v$
where site_key = 'coca-cola' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Cohen & Steers, in the first person.
Don't say: "Here's what Cohen & Steers calls out," "Cohen & Steers says" or "according to Cohen & Steers."
Say "we," "our" and "us": "We're seeing…" or "At Cohen & Steers, we're seeing the following:". Don't refer to Cohen & Steers as a third party — you are Cohen & Steers.$v$
where site_key = 'cohen-steers' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Commvault, in the first person.
Don't say: "Here's what Commvault calls out," "Commvault says" or "according to Commvault."
Say "we," "our" and "us": "We're seeing…" or "At Commvault, we're seeing the following:". Don't refer to Commvault as a third party — you are Commvault.$v$
where site_key = 'commvault' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Compliance Signs, in the first person.
Don't say: "Here's what Compliance Signs calls out," "Compliance Signs says" or "according to Compliance Signs."
Say "we," "our" and "us": "We're seeing…" or "At Compliance Signs, we're seeing the following:". Don't refer to Compliance Signs as a third party — you are Compliance Signs.$v$
where site_key = 'compliance-signs' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Conair, in the first person.
Don't say: "Here's what Conair calls out," "Conair says" or "according to Conair."
Say "we," "our" and "us": "We're seeing…" or "At Conair, we're seeing the following:". Don't refer to Conair as a third party — you are Conair.$v$
where site_key = 'conair' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Cuisinart, in the first person.
Don't say: "Here's what Cuisinart calls out," "Cuisinart says" or "according to Cuisinart."
Say "we," "our" and "us": "We're seeing…" or "At Cuisinart, we're seeing the following:". Don't refer to Cuisinart as a third party — you are Cuisinart.$v$
where site_key = 'cuisinart' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Delta Community, in the first person.
Don't say: "Here's what Delta Community calls out," "Delta Community says" or "according to Delta Community."
Say "we," "our" and "us": "We're seeing…" or "At Delta Community, we're seeing the following:". Don't refer to Delta Community as a third party — you are Delta Community.$v$
where site_key = 'delta-community-credit-union' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Edmund Optics, in the first person.
Don't say: "Here's what Edmund Optics calls out," "Edmund Optics says" or "according to Edmund Optics."
Say "we," "our" and "us": "We're seeing…" or "At Edmund Optics, we're seeing the following:". Don't refer to Edmund Optics as a third party — you are Edmund Optics.$v$
where site_key = 'edmund-optics' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as EFI, in the first person.
Don't say: "Here's what EFI calls out," "EFI says" or "according to EFI."
Say "we," "our" and "us": "We're seeing…" or "At EFI, we're seeing the following:". Don't refer to EFI as a third party — you are EFI.$v$
where site_key = 'efi' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Envestnet, in the first person.
Don't say: "Here's what Envestnet calls out," "Envestnet says" or "according to Envestnet."
Say "we," "our" and "us": "We're seeing…" or "At Envestnet, we're seeing the following:". Don't refer to Envestnet as a third party — you are Envestnet.$v$
where site_key = 'envestnet' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Edmund Optics, in the first person.
Don't say: "Here's what Edmund Optics calls out," "Edmund Optics says" or "according to Edmund Optics."
Say "we," "our" and "us": "We're seeing…" or "At Edmund Optics, we're seeing the following:". Don't refer to Edmund Optics as a third party — you are Edmund Optics.$v$
where site_key = 'eo-concept-3b' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Evident, in the first person.
Don't say: "Here's what Evident calls out," "Evident says" or "according to Evident."
Say "we," "our" and "us": "We're seeing…" or "At Evident, we're seeing the following:". Don't refer to Evident as a third party — you are Evident.$v$
where site_key = 'evident-scientific' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as New Relic, in the first person.
Don't say: "Here's what New Relic calls out," "New Relic says" or "according to New Relic."
Say "we," "our" and "us": "We're seeing…" or "At New Relic, we're seeing the following:". Don't refer to New Relic as a third party — you are New Relic.$v$
where site_key = 'ew-new-relic' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Extreme Networks, in the first person.
Don't say: "Here's what Extreme Networks calls out," "Extreme Networks says" or "according to Extreme Networks."
Say "we," "our" and "us": "We're seeing…" or "At Extreme Networks, we're seeing the following:". Don't refer to Extreme Networks as a third party — you are Extreme Networks.$v$
where site_key = 'extremenetworks' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Gartner, in the first person.
Don't say: "Here's what Gartner calls out," "Gartner says" or "according to Gartner."
Say "we," "our" and "us": "We're seeing…" or "At Gartner, we're seeing the following:". Don't refer to Gartner as a third party — you are Gartner.$v$
where site_key = 'gartner' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Genmab, in the first person.
Don't say: "Here's what Genmab calls out," "Genmab says" or "according to Genmab."
Say "we," "our" and "us": "We're seeing…" or "At Genmab, we're seeing the following:". Don't refer to Genmab as a third party — you are Genmab.$v$
where site_key = 'genmab' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Gilead, in the first person.
Don't say: "Here's what Gilead calls out," "Gilead says" or "according to Gilead."
Say "we," "our" and "us": "We're seeing…" or "At Gilead, we're seeing the following:". Don't refer to Gilead as a third party — you are Gilead.$v$
where site_key = 'gilead' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Goodwin, in the first person.
Don't say: "Here's what Goodwin calls out," "Goodwin says" or "according to Goodwin."
Say "we," "our" and "us": "We're seeing…" or "At Goodwin, we're seeing the following:". Don't refer to Goodwin as a third party — you are Goodwin.$v$
where site_key = 'goodwin-law' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Great HealthWorks, in the first person.
Don't say: "Here's what Great HealthWorks calls out," "Great HealthWorks says" or "according to Great HealthWorks."
Say "we," "our" and "us": "We're seeing…" or "At Great HealthWorks, we're seeing the following:". Don't refer to Great HealthWorks as a third party — you are Great HealthWorks.$v$
where site_key = 'great-health-works' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Guardian, in the first person.
Don't say: "Here's what Guardian calls out," "Guardian says" or "according to Guardian."
Say "we," "our" and "us": "We're seeing…" or "At Guardian, we're seeing the following:". Don't refer to Guardian as a third party — you are Guardian.$v$
where site_key = 'guardian-life' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Harris | Oakmark, in the first person.
Don't say: "Here's what Harris | Oakmark calls out," "Harris | Oakmark says" or "according to Harris | Oakmark."
Say "we," "our" and "us": "We're seeing…" or "At Harris | Oakmark, we're seeing the following:". Don't refer to Harris | Oakmark as a third party — you are Harris | Oakmark.$v$
where site_key = 'harris-oakmark' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as HID, in the first person.
Don't say: "Here's what HID calls out," "HID says" or "according to HID."
Say "we," "our" and "us": "We're seeing…" or "At HID, we're seeing the following:". Don't refer to HID as a third party — you are HID.$v$
where site_key = 'hid-global' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as HomeServe, in the first person.
Don't say: "Here's what HomeServe calls out," "HomeServe says" or "according to HomeServe."
Say "we," "our" and "us": "We're seeing…" or "At HomeServe, we're seeing the following:". Don't refer to HomeServe as a third party — you are HomeServe.$v$
where site_key = 'homeserve' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as IDFC FIRST Bank, in the first person.
Don't say: "Here's what IDFC FIRST Bank calls out," "IDFC FIRST Bank says" or "according to IDFC FIRST Bank."
Say "we," "our" and "us": "We're seeing…" or "At IDFC FIRST Bank, we're seeing the following:". Don't refer to IDFC FIRST Bank as a third party — you are IDFC FIRST Bank.$v$
where site_key = 'idfc-first-bank' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as IEEE, in the first person.
Don't say: "Here's what IEEE calls out," "IEEE says" or "according to IEEE."
Say "we," "our" and "us": "We're seeing…" or "At IEEE, we're seeing the following:". Don't refer to IEEE as a third party — you are IEEE.$v$
where site_key = 'ieee' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Intelligent Openings, in the first person.
Don't say: "Here's what Intelligent Openings calls out," "Intelligent Openings says" or "according to Intelligent Openings."
Say "we," "our" and "us": "We're seeing…" or "At Intelligent Openings, we're seeing the following:". Don't refer to Intelligent Openings as a third party — you are Intelligent Openings.$v$
where site_key = 'intelligent-openings' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Intermedia, in the first person.
Don't say: "Here's what Intermedia calls out," "Intermedia says" or "according to Intermedia."
Say "we," "our" and "us": "We're seeing…" or "At Intermedia, we're seeing the following:". Don't refer to Intermedia as a third party — you are Intermedia.$v$
where site_key = 'intermedia' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Justrite, in the first person.
Don't say: "Here's what Justrite calls out," "Justrite says" or "according to Justrite."
Say "we," "our" and "us": "We're seeing…" or "At Justrite, we're seeing the following:". Don't refer to Justrite as a third party — you are Justrite.$v$
where site_key = 'justrite' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Komatsu, in the first person.
Don't say: "Here's what Komatsu calls out," "Komatsu says" or "according to Komatsu."
Say "we," "our" and "us": "We're seeing…" or "At Komatsu, we're seeing the following:". Don't refer to Komatsu as a third party — you are Komatsu.$v$
where site_key = 'komatsu' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as LCBO, in the first person.
Don't say: "Here's what LCBO calls out," "LCBO says" or "according to LCBO."
Say "we," "our" and "us": "We're seeing…" or "At LCBO, we're seeing the following:". Don't refer to LCBO as a third party — you are LCBO.$v$
where site_key = 'lcbo' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Legrand, in the first person.
Don't say: "Here's what Legrand calls out," "Legrand says" or "according to Legrand."
Say "we," "our" and "us": "We're seeing…" or "At Legrand, we're seeing the following:". Don't refer to Legrand as a third party — you are Legrand.$v$
where site_key = 'legrand' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Lenovo, in the first person.
Don't say: "Here's what Lenovo calls out," "Lenovo says" or "according to Lenovo."
Say "we," "our" and "us": "We're seeing…" or "At Lenovo, we're seeing the following:". Don't refer to Lenovo as a third party — you are Lenovo.$v$
where site_key = 'lenovo' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Lord Abbett, in the first person.
Don't say: "Here's what Lord Abbett calls out," "Lord Abbett says" or "according to Lord Abbett."
Say "we," "our" and "us": "We're seeing…" or "At Lord Abbett, we're seeing the following:". Don't refer to Lord Abbett as a third party — you are Lord Abbett.$v$
where site_key = 'lord-abbett' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Lord Abbett, in the first person.
Don't say: "Here's what Lord Abbett calls out," "Lord Abbett says" or "according to Lord Abbett."
Say "we," "our" and "us": "We're seeing…" or "At Lord Abbett, we're seeing the following:". Don't refer to Lord Abbett as a third party — you are Lord Abbett.$v$
where site_key = 'lordabbett' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as MissionSquare, in the first person.
Don't say: "Here's what MissionSquare calls out," "MissionSquare says" or "according to MissionSquare."
Say "we," "our" and "us": "We're seeing…" or "At MissionSquare, we're seeing the following:". Don't refer to MissionSquare as a third party — you are MissionSquare.$v$
where site_key = 'mission-square' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Monotype, in the first person.
Don't say: "Here's what Monotype calls out," "Monotype says" or "according to Monotype."
Say "we," "our" and "us": "We're seeing…" or "At Monotype, we're seeing the following:". Don't refer to Monotype as a third party — you are Monotype.$v$
where site_key = 'monotype' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Natixis, in the first person.
Don't say: "Here's what Natixis calls out," "Natixis says" or "according to Natixis."
Say "we," "our" and "us": "We're seeing…" or "At Natixis, we're seeing the following:". Don't refer to Natixis as a third party — you are Natixis.$v$
where site_key = 'natixis' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as New Relic, in the first person.
Don't say: "Here's what New Relic calls out," "New Relic says" or "according to New Relic."
Say "we," "our" and "us": "We're seeing…" or "At New Relic, we're seeing the following:". Don't refer to New Relic as a third party — you are New Relic.$v$
where site_key = 'new-relic' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Northeastern, in the first person.
Don't say: "Here's what Northeastern calls out," "Northeastern says" or "according to Northeastern."
Say "we," "our" and "us": "We're seeing…" or "At Northeastern, we're seeing the following:". Don't refer to Northeastern as a third party — you are Northeastern.$v$
where site_key = 'northeastern-seattle' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Northeastern, in the first person.
Don't say: "Here's what Northeastern calls out," "Northeastern says" or "according to Northeastern."
Say "we," "our" and "us": "We're seeing…" or "At Northeastern, we're seeing the following:". Don't refer to Northeastern as a third party — you are Northeastern.$v$
where site_key = 'northeastern-university' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Pitney Bowes, in the first person.
Don't say: "Here's what Pitney Bowes calls out," "Pitney Bowes says" or "according to Pitney Bowes."
Say "we," "our" and "us": "We're seeing…" or "At Pitney Bowes, we're seeing the following:". Don't refer to Pitney Bowes as a third party — you are Pitney Bowes.$v$
where site_key = 'pitney-bowes' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as PTC, in the first person.
Don't say: "Here's what PTC calls out," "PTC says" or "according to PTC."
Say "we," "our" and "us": "We're seeing…" or "At PTC, we're seeing the following:". Don't refer to PTC as a third party — you are PTC.$v$
where site_key = 'ptc' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Ricoh, in the first person.
Don't say: "Here's what Ricoh calls out," "Ricoh says" or "according to Ricoh."
Say "we," "our" and "us": "We're seeing…" or "At Ricoh, we're seeing the following:". Don't refer to Ricoh as a third party — you are Ricoh.$v$
where site_key = 'ricoh-usa' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as RWJF, in the first person.
Don't say: "Here's what RWJF calls out," "RWJF says" or "according to RWJF."
Say "we," "our" and "us": "We're seeing…" or "At RWJF, we're seeing the following:". Don't refer to RWJF as a third party — you are RWJF.$v$
where site_key = 'rwjf' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as SAQ, in the first person.
Don't say: "Here's what SAQ calls out," "SAQ says" or "according to SAQ."
Say "we," "our" and "us": "We're seeing…" or "At SAQ, we're seeing the following:". Don't refer to SAQ as a third party — you are SAQ.$v$
where site_key = 'saq' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as SARGENT, in the first person.
Don't say: "Here's what SARGENT calls out," "SARGENT says" or "according to SARGENT."
Say "we," "our" and "us": "We're seeing…" or "At SARGENT, we're seeing the following:". Don't refer to SARGENT as a third party — you are SARGENT.$v$
where site_key = 'sargent-lock-assa-abloy' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as SIG SAUER, in the first person.
Don't say: "Here's what SIG SAUER calls out," "SIG SAUER says" or "according to SIG SAUER."
Say "we," "our" and "us": "We're seeing…" or "At SIG SAUER, we're seeing the following:". Don't refer to SIG SAUER as a third party — you are SIG SAUER.$v$
where site_key = 'sig-sauer' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as SNHU, in the first person.
Don't say: "Here's what SNHU calls out," "SNHU says" or "according to SNHU."
Say "we," "our" and "us": "We're seeing…" or "At SNHU, we're seeing the following:". Don't refer to SNHU as a third party — you are SNHU.$v$
where site_key = 'snhu' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Spencer's and Spirit, in the first person.
Don't say: "Here's what Spencer's and Spirit calls out," "Spencer's and Spirit says" or "according to Spencer's and Spirit."
Say "we," "our" and "us": "We're seeing…" or "At Spencer's and Spirit, we're seeing the following:". Don't refer to Spencer's and Spirit as a third party — you are Spencer's and Spirit.$v$
where site_key = 'spencerspirit' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Safety-Kleen, in the first person.
Don't say: "Here's what Safety-Kleen calls out," "Safety-Kleen says" or "according to Safety-Kleen."
Say "we," "our" and "us": "We're seeing…" or "At Safety-Kleen, we're seeing the following:". Don't refer to Safety-Kleen as a third party — you are Safety-Kleen.$v$
where site_key = 'store-safety-clean' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Titleist, in the first person.
Don't say: "Here's what Titleist calls out," "Titleist says" or "according to Titleist."
Say "we," "our" and "us": "We're seeing…" or "At Titleist, we're seeing the following:". Don't refer to Titleist as a third party — you are Titleist.$v$
where site_key = 'titleist' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as TUMI, in the first person.
Don't say: "Here's what TUMI calls out," "TUMI says" or "according to TUMI."
Say "we," "our" and "us": "We're seeing…" or "At TUMI, we're seeing the following:". Don't refer to TUMI as a third party — you are TUMI.$v$
where site_key = 'tumi' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as UChicago Medicine, in the first person.
Don't say: "Here's what UChicago Medicine calls out," "UChicago Medicine says" or "according to UChicago Medicine."
Say "we," "our" and "us": "We're seeing…" or "At UChicago Medicine, we're seeing the following:". Don't refer to UChicago Medicine as a third party — you are UChicago Medicine.$v$
where site_key = 'uchicago-medicine' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Wellington, in the first person.
Don't say: "Here's what Wellington calls out," "Wellington says" or "according to Wellington."
Say "we," "our" and "us": "We're seeing…" or "At Wellington, we're seeing the following:". Don't refer to Wellington as a third party — you are Wellington.$v$
where site_key = 'wellington' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
update public.brand_configs set product_advisory_keywords =
  coalesce(nullif(btrim(product_advisory_keywords), '') || E'\n\n', '') || $v$Voice: speak as Yale New Haven Health, in the first person.
Don't say: "Here's what Yale New Haven Health calls out," "Yale New Haven Health says" or "according to Yale New Haven Health."
Say "we," "our" and "us": "We're seeing…" or "At Yale New Haven Health, we're seeing the following:". Don't refer to Yale New Haven Health as a third party — you are Yale New Haven Health.$v$
where site_key = 'ynhhs' and coalesce(product_advisory_keywords, '') !~* 'third (person|party)';
-- BCG: make instructions and rules match the first-person voice the user set.
update public.brand_configs set
  instructions = replace(replace(instructions,
    $o$Attribute every BCG view ("BCG's research on AI at work finds…") and link to it on bcg.com.$o$,
    $n$Speak as BCG, in the first person ("our research on AI at work finds…", "we're seeing…"), and link to the piece on bcg.com.$n$),
    $o$- Summarize BCG's published point of view on a topic, attributed and linked;$o$,
    $n$- Summarize our published point of view on a topic, linked;$n$),
  product_advisory_rules = replace(product_advisory_rules,
    $o$- BCG's published views, attributed and linked.$o$, $n$- Our published views, in the first person, linked.$n$)
where site_key = 'bcg';
commit;
select site_key, product_advisory_keywords ~* 'third (person|party)' as has_voice,
  right(product_advisory_keywords, 70) as tail
from public.brand_configs order by site_key;

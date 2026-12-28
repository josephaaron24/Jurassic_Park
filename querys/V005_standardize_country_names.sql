BEGIN;


-- 1. Update 'USA to 'United States' in the excavation_sites table

UPDATE public.excavation_sites
SET country = 'United States'
WHERE country = 'USA';


-- 2. Add database guardrail to block abbreviations in future inserts/updates
ALTER TABLE public.excavation_sites
ADD CONSTRAINT chk_no_country_abbreviations
CHECK (country NOT IN ('USA', 'UK'));


COMMIT;
BEGIN;


-- Drop the existing view first so PostgreSQL allows renaming columns cleanly
DROP VIEW IF EXISTS public.dinosaur_locations;



CREATE VIEW public.dinosaur_locations AS
SELECT
    d.dino_id,
    d.name AS "Species",
    d.diet AS "Diet",
    d.weight_tons::FLOAT AS "Weight (Tons)",
    d.enclosure_zone AS "Enclosure Zone",
    d.period AS "Period",
    e.site_name AS "Excavation Site",
    e.region AS "Region",
    e.country AS "Country",
    -- Fan out co-located species (~0.25 deg) so overlapping map pins are clickable
    (e.latitude + (SIN(d.dino_id * 1.7) * 0.25))::FLOAT AS latitude,
    (e.longitude + (COS(d.dino_id * 1.7) * 0.25))::FLOAT AS longitude


FROM public.dinosaurs d
LEFT JOIN public.excavation_sites e
    ON d.dino_id = e.dino_id;



COMMIT;
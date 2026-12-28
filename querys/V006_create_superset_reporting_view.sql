BEGIN;


CREATE OR REPLACE VIEW public.dinosaur_locations AS
SELECT
     d.dino_id,
    d.name AS dinosaur,
    d.diet,
    d.weight_tons::FLOAT AS weight_tons,
    d.enclosure_zone,
    d.period,
    e.site_name,
    e.region,
    e.country,
    e.latitude::FLOAT AS latitude,
    e.longitude::FLOAT AS longitude

FROM public.dinosaurs d
LEFT JOIN public.excavation_sites e
    ON d.dino_id = e.dino_id;



COMMIT;
BEGIN;


-- Add Acrocanthosaurus to the dinosaurs table
INSERT INTO public.dinosaurs (name, diet, weight_tons, enclosure_zone, period)
SELECT 'Acrocanthosaurus', 'Carnivore', 6.20, 'Zone A', 'Cretaceous'
WHERE NOT EXISTS (
    SELECT 1 FROM public.dinosaurs WHERE name = 'Acrocanthosaurus'
);


-- Link Acrocanthosaurus to its excavation site
INSERT INTO public.excavation_sites (dino_id, site_name, region, country, latitude, longitude)
SELECT d.dino_id, 'Glen Rose Formation', 'Texas', 'USA', 32.250000, -97.750000
FROM public.dinosaurs d
WHERE d.name = 'Acrocanthosaurus'
  AND NOT EXISTS (
      SELECT 1 FROM public.excavation_sites e WHERE e.dino_id = d.dino_id
  );

  -- QA Audit: Verify Acrocanthosaurus joined cleanly with zero NULLs
SELECT 
    d.dino_id,
    d.name,
    d.diet,
    d.weight_tons,
    d.enclosure_zone,
    d.period,
    e.site_id,
    e.site_name,
    e.region,
    e.country,
    e.latitude,
    e.longitude
FROM public.dinosaurs d
LEFT JOIN public.excavation_sites e 
    ON d.dino_id = e.dino_id
WHERE d.name = 'Acrocanthosaurus';



COMMIT;
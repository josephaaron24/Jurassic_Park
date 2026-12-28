BEGIN;


-- 1. Build the table + index inside the temporary transaction
CREATE TABLE public.excavation_sites (
    site_id SERIAL PRIMARY KEY,
    dino_id INTEGER NOT NULL REFERENCES public.dinosaurs(dino_id) ON DELETE CASCADE,
    site_name VARCHAR(100) NOT NULL,
    region VARCHAR(100),
    country VARCHAR(100),
    latitude DECIMAL(9,6),
    longitude DECIMAL(9,6)
);

CREATE INDEX idx_excavation_sites_dino_id ON public.excavation_sites(dino_id);


INSERT INTO public.excavation_sites (dino_id, site_name, region, country, latitude, longitude)
SELECT d.dino_id, 'Kem Kem Beds', 'Errachidia', 'Morocco', 30.900000, -4.000000
FROM public.dinosaurs d
WHERE d.name = 'Carcharodontosaurus'
  AND NOT EXISTS (
      SELECT 1 FROM public.excavation_sites e WHERE e.dino_id = d.dino_id
  );


-- 2. Insert your test data
INSERT INTO public.excavation_sites (dino_id, site_name, region, country, latitude, longitude)
SELECT d.dino_id, v.site_name, v.region, v.country, v.latitude, v.longitude
FROM (VALUES
    ('Tyrannosaurus Rex', 'Hell Creek Formation', 'Montana', 'USA', 47.530000, -106.900000),
    ('Triceratops', 'Lance Formation', 'Wyoming', 'USA', 43.000000, -104.500000),
    ('Velociraptor', 'Djadochta Formation', 'Gobi Desert', 'Mongolia', 44.133333, 103.616667),
    ('Brachiosaurus', 'Morrison Formation', 'Colorado', 'USA', 39.150000, -108.700000),
    ('Stegosaurus', 'Morrison Formation', 'Wyoming', 'USA', 41.900000, -105.900000),
    ('Ankylosaurus', 'Hell Creek Formation', 'Montana', 'USA', 47.550000, -106.850000),
    ('Spinosaurus', 'Kem Kem Beds', 'Errachidia', 'Morocco', 30.900000, -4.000000),
    ('Parasaurolophus', 'Dinosaur Park Formation', 'Alberta', 'Canada', 50.750000, -111.500000),
    ('Allosaurus', 'Cleveland-Lloyd Dinosaur Quarry', 'Utah', 'USA', 39.323611, -110.688056),
    ('Diplodocus', 'Morrison Formation', 'Wyoming', 'USA', 41.890000, -105.950000),
    ('Dilophosaurus', 'Kayenta Formation', 'Arizona', 'USA', 36.110000, -111.240000),
    ('Carnotaurus', 'La Colonia Formation', 'Chubut', 'Argentina', -42.500000, -67.500000),
    ('Pachycephalosaurus', 'Hell Creek Formation', 'South Dakota', 'USA', 45.600000, -103.500000),
    ('Gallimimus', 'Nemegt Formation', 'Gobi Desert', 'Mongolia', 43.500000, 101.050000),
    ('Baryonyx', 'Weald Clay Formation', 'Surrey', 'United Kingdom', 51.160000, -0.350000),
    ('Iguanodon', 'Bernissart', 'Hainaut', 'Belgium', 50.470000, 3.650000),
    ('Therizinosaurus', 'Nemegt Formation', 'Gobi Desert', 'Mongolia', 43.480000, 101.080000),
    ('Compsognathus', 'Solnhofen Limestone', 'Bavaria', 'Germany', 48.890000, 11.000000),
    ('Oviraptor', 'Djadochta Formation', 'Gobi Desert', 'Mongolia', 44.140000, 103.620000),
    ('Giganotosaurus', 'Candeleros Formation', 'Neuquén', 'Argentina', -39.260000, -68.950000),
    ('Argentinosaurus', 'Huincul Formation', 'Neuquén', 'Argentina', -38.930000, -69.180000),
    ('Deinonychus', 'Cloverly Formation', 'Montana', 'USA', 45.450000, -108.900000),
    ('Corythosaurus', 'Dinosaur Park Formation', 'Alberta', 'Canada', 50.760000, -111.520000),
    ('Ceratosaurus', 'Morrison Formation', 'Colorado', 'USA', 38.550000, -105.220000),
    ('Kentrosaurus', 'Tendaguru Formation', 'Lindi', 'Tanzania', -9.670000, 39.330000),
    ('Deinocheirus', 'Nemegt Formation', 'Gobi Desert', 'Mongolia', 43.520000, 101.020000),
    ('Styracosaurus', 'Dinosaur Park Formation', 'Alberta', 'Canada', 50.740000, -111.490000),
    ('Troodon', 'Judith River Formation', 'Montana', 'USA', 47.720000, -109.620000),
    ('Apatosaurus', 'Morrison Formation', 'Colorado', 'USA', 39.160000, -108.720000),
    ('Coelophysis', 'Ghost Ranch', 'New Mexico', 'USA', 36.330000, -106.470000),
    ('Plateosaurus', 'Trossingen', 'Baden-Württemberg', 'Germany', 48.070000, 8.640000),
    ('Herrerasaurus', 'Ischigualasto Provincial Park', 'San Juan', 'Argentina', -30.160000, -67.840000),
    ('Eoraptor', 'Ischigualasto Provincial Park', 'San Juan', 'Argentina', -30.150000, -67.850000),
    ('Liliensternus', 'Trossingen Formation', 'Thuringia', 'Germany', 50.700000, 10.900000),
    ('Melanorosaurus', 'Elliot Formation', 'Eastern Cape', 'South Africa', -30.650000, 27.150000),
    ('Mussaurus', 'Laguna Colorada Formation', 'Santa Cruz', 'Argentina', -47.500000, -68.500000),
    ('Procompsognathus', 'Löwenstein Formation', 'Baden-Württemberg', 'Germany', 48.950000, 9.480000)
) AS v(dino_name, site_name, region, country, latitude, longitude)
JOIN public.dinosaurs d ON d.name = v.dino_name;

-- 3. Preview your joined results right inside the same transaction
SELECT d.dino_id, d.name, e.site_name, e.country
FROM public.dinosaurs d
LEFT JOIN public.excavation_sites e ON d.dino_id = e.dino_id
ORDER BY d.dino_id;


COMMIT;

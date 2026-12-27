CREATE TABLE dinosaurs (
    dino_id SERIAL PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    diet VARCHAR(20),
    weight_tons NUMERIC(5, 2),
    enclosure_zone VARCHAR(10)
);

--TRUNCATE TABLE dinosaurs RESTART IDENTITY;
INSERT INTO dinosaurs (name, diet, weight_tons, enclosure_zone)
VALUES 
    ('Tyrannosaurus Rex', 'Carnivore', 8.50, 'Zone A'),
    ('Triceratops', 'Herbivore', 6.00, 'Zone B'),
    ('Velociraptor', 'Carnivore', 0.02, 'Zone A'),
    ('Brachiosaurus', 'Herbivore', 35.00, 'Zone C'),
    ('Stegosaurus', 'Herbivore', 3.50, 'Zone B');


INSERT INTO dinosaurs (name, diet, weight_tons, enclosure_zone)
VALUES
    ('Ankylosaurus', 'Herbivore', 6.50, 'Zone B'),
    ('Spinosaurus', 'Carnivore', 7.40, 'Zone D'),
    ('Parasaurolophus', 'Herbivore', 2.80, 'Zone D'),
    ('Allosaurus', 'Carnivore', 2.30, 'Zone A'),
    ('Diplodocus', 'Herbivore', 15.00, 'Zone C'),
    ('Dilophosaurus', 'Carnivore', 0.40, 'Zone D');


INSERT INTO dinosaurs (name, diet, weight_tons, enclosure_zone)
VALUES 
    ('Carnotaurus', 'Carnivore', 1.50, 'Zone A'),
    ('Pachycephalosaurus', 'Herbivore', 0.45, 'Zone B'),
    ('Gallimimus', 'Omnivore', 0.44, 'Zone C'),
    ('Baryonyx', 'Carnivore', 1.90, 'Zone D'),
    ('Iguanodon', 'Herbivore', 3.20, 'Zone B'),
    ('Therizinosaurus', 'Herbivore', 5.00, 'Zone C'),
    ('Compsognathus', 'Carnivore', 0.01, 'Zone D'),
    ('Oviraptor', 'Omnivore', 0.04, 'Zone A');



INSERT INTO dinosaurs (name, diet, weight_tons, enclosure_zone)
VALUES 
    ('Giganotosaurus', 'Carnivore', 8.00, 'Zone A'),
    ('Argentinosaurus', 'Herbivore', 70.00, 'Zone C'),
    ('Deinonychus', 'Carnivore', 0.08, 'Zone A'),
    ('Corythosaurus', 'Herbivore', 3.80, 'Zone B'),
    ('Ceratosaurus', 'Carnivore', 0.98, 'Zone D'),
    ('Kentrosaurus', 'Herbivore', 1.50, 'Zone B'),
    ('Deinocheirus', 'Omnivore', 6.40, 'Zone D'),
    ('Styracosaurus', 'Herbivore', 2.70, 'Zone B'),
    ('Troodon', 'Omnivore', 0.05, 'Zone A'),
    ('Apatosaurus', 'Herbivore', 22.00, 'Zone C');


ALTER TABLE dinosaurs
ADD COLUMN period VARCHAR(30);


INSERT INTO dinosaurs (name, diet, weight_tons, enclosure_zone, period)
VALUES 
    ('Coelophysis', 'Carnivore', 0.02, 'Zone D', 'Triassic'),
    ('Plateosaurus', 'Herbivore', 4.00, 'Zone C', 'Triassic'),
    ('Herrerasaurus', 'Carnivore', 0.35, 'Zone A', 'Triassic'),
    ('Eoraptor', 'Omnivore', 0.01, 'Zone D', 'Triassic'),
    ('Liliensternus', 'Carnivore', 0.13, 'Zone A', 'Triassic'),
    ('Melanorosaurus', 'Herbivore', 1.30, 'Zone C', 'Triassic'),
    ('Mussaurus', 'Herbivore', 1.00, 'Zone B', 'Triassic'),
    ('Procompsognathus', 'Carnivore', 0.01, 'Zone D', 'Triassic');


--Update all Cretacious species
UPDATE dinosaurs
SET period = 'Cretacious'
WHERE name IN (
    'Tyrannosaurus Rex', 'Triceratops', 'Velociraptor', 'Ankylosaurus', 
    'Spinosaurus', 'Parasaurolophus', 'Carnotaurus', 'Pachycephalosaurus', 
    'Gallimimus', 'Therizinosaurus', 'Oviraptor', 'Giganotosaurus', 
    'Argentinosaurus', 'Corythosaurus', 'Deinocheirus', 'Styracosaurus', 
    'Troodon', 'Baryonyx', 'Iguanodon', 'Deinonychus'
);

-- Update all Jurassic species
UPDATE dinosaurs 
SET period = 'Jurassic' 
WHERE name IN (
    'Brachiosaurus', 'Stegosaurus', 'Allosaurus', 'Diplodocus', 
    'Compsognathus', 'Ceratosaurus', 'Kentrosaurus', 'Apatosaurus', 
    'Dilophosaurus'
);

--Update all Triassic species
UPDATE dinosaurs 
SET period = 'Triassic' 
WHERE name IN (
    'Coelophysis', 'Plateosaurus', 'Herrerasaurus', 'Eoraptor', 
    'Liliensternus', 'Melanorosaurus', 'Mussaurus', 'Procompsognathus'
);



SELECT period, COUNT(*) AS species_count, ROUND(AVG(weight_tons), 2) AS avg_weight
FROM dinosaurs
GROUP BY period
ORDER BY species_count DESC;




BEGIN;

-- 1. Fix all 'Cretacious' typos to 'Cretaceous'

UPDATE public.dinosaurs
SET period = 'Cretaceous'
WHERE period = 'Cretacious';

-- 2. Add a guardrail so 'Cretacious' can never be inserted again

ALTER TABLE public.dinosaurs
ADD CONSTRAINT chk_valid_period
CHECK (period IN ('Triassic', 'Jurassic', 'Cretaceous'));


-- 3. Audit check: Confirm zero 'Cretacious' rows remain
SELECT period, COUNT(*) AS dino_count
FROM public.dinosaurs
GROUP BY period
ORDER BY dino_count DESC;


COMMIT;